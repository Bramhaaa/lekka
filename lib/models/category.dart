import 'package:isar/isar.dart';
import 'package:uuid/uuid.dart';

import '../core/constants.dart';

part 'category.g.dart';

/// Category model for organizing expenses
/// 
/// Categories help users organize their expenses and provide
/// analytics breakdowns. Supports sync and soft delete.
@collection
class Category {
  Id id = Isar.autoIncrement;
  
  @Index(unique: true)
  String uuid = '';
  
  @Index()
  String? userId;
  
  @Index()
  String name = '';
  
  String color = '#2196F3'; // Hex color code
  String icon = 'category';  // Icon identifier
  
  @Index()
  DateTime? createdAt;
  
  @Index()
  DateTime? updatedAt;
  
  DateTime? deletedAt;
  
  @Enumerated(EnumType.name)
  SyncStatus syncStatus = SyncStatus.pending;
  
  int version = 1;
  String? originDeviceId;
  
  // Remote sync fields
  String? remoteId;
  DateTime? lastSyncAt;
  
  /// Default constructor
  Category({
    this.uuid = '',
    this.userId,
    this.name = '',
    this.color = '#2196F3',
    this.icon = 'category',
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.syncStatus = SyncStatus.pending,
    this.version = 1,
    this.originDeviceId,
    this.remoteId,
    this.lastSyncAt,
  }) {
    if (uuid.isEmpty) {
      this.uuid = const Uuid().v4();
    }
    if (name.isEmpty) {
      this.name = 'Untitled Category';
    }
    if (createdAt == null) {
      this.createdAt = DateTime.now();
    }
    if (updatedAt == null) {
      this.updatedAt = DateTime.now();
    }
  }
  
  /// Create a copy of this category with updated fields
  Category copyWith({
    String? uuid,
    String? userId,
    String? name,
    String? color,
    String? icon,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
    SyncStatus? syncStatus,
    int? version,
    String? originDeviceId,
    String? remoteId,
    DateTime? lastSyncAt,
  }) {
    final newCategory = Category(
      uuid: uuid ?? this.uuid,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      color: color ?? this.color,
      icon: icon ?? this.icon,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      version: version ?? this.version,
      originDeviceId: originDeviceId ?? this.originDeviceId,
      remoteId: remoteId ?? this.remoteId,
      lastSyncAt: lastSyncAt ?? this.lastSyncAt,
    );
    newCategory.id = id;
    return newCategory;
  }
  
  /// Mark category for sync (increments version and sets sync status)
  Category markForSync() {
    return copyWith(
      updatedAt: DateTime.now(),
      syncStatus: SyncStatus.pending,
      version: version + 1,
    );
  }
  
  /// Mark category as successfully synced
  Category markSynced({String? remoteId}) {
    return copyWith(
      syncStatus: SyncStatus.synced,
      remoteId: remoteId ?? this.remoteId,
      lastSyncAt: DateTime.now(),
    );
  }
  
  /// Mark category as having sync conflict
  Category markConflict() {
    return copyWith(
      syncStatus: SyncStatus.conflict,
    );
  }
  
  /// Mark category as sync failed
  Category markSyncFailed() {
    return copyWith(
      syncStatus: SyncStatus.failed,
    );
  }
  
  /// Mark category as currently syncing
  Category markSyncing() {
    return copyWith(
      syncStatus: SyncStatus.syncing,
    );
  }
  
  /// Soft delete this category
  Category softDelete() {
    return copyWith(
      deletedAt: DateTime.now(),
      updatedAt: DateTime.now(),
      syncStatus: SyncStatus.pending,
      version: version + 1,
    );
  }
  
  /// Check if this category is deleted
  bool get isDeleted => deletedAt != null;
  
  /// Check if this category needs sync
  bool get needsSync => syncStatus == SyncStatus.pending || syncStatus == SyncStatus.failed;
  
  /// Check if this category is currently syncing
  bool get isSyncing => syncStatus == SyncStatus.syncing;
  
  /// Check if this category has a conflict
  bool get hasConflict => syncStatus == SyncStatus.conflict;
  
  /// Convert to JSON for API calls
  Map<String, dynamic> toJson() {
    return {
      'id': remoteId ?? uuid,
      'user_id': userId,
      'name': name,
      'color': color,
      'icon': icon,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
      'deleted_at': deletedAt?.toIso8601String(),
      'version': version,
      'origin_device_id': originDeviceId,
    };
  }
  
  /// Create from JSON (API response)
  static Category fromJson(Map<String, dynamic> json) {
    return Category(
      uuid: json['local_id'] as String? ?? const Uuid().v4(),
      userId: json['user_id'] as String?,
      name: json['name'] as String? ?? '',
      color: json['color'] as String? ?? '#2196F3',
      icon: json['icon'] as String? ?? 'category',
      createdAt: json['created_at'] != null ? DateTime.parse(json['created_at'] as String) : null,
      updatedAt: json['updated_at'] != null ? DateTime.parse(json['updated_at'] as String) : null,
      deletedAt: json['deleted_at'] != null 
          ? DateTime.parse(json['deleted_at'] as String)
          : null,
      syncStatus: SyncStatus.synced,
      version: json['version'] as int? ?? 1,
      originDeviceId: json['origin_device_id'] as String?,
      remoteId: json['id'] as String?,
    );
  }
  
  /// Resolve conflict between local and remote versions
  static Category resolveConflict(Category local, Category remote) {
    final localUpdated = local.updatedAt;
    final remoteUpdated = remote.updatedAt;
    
    if (localUpdated == null || remoteUpdated == null) {
      return localUpdated != null ? local : remote;
    }
    
    // If timestamps are equal, use version as tiebreaker
    if (localUpdated.isAtSameMomentAs(remoteUpdated)) {
      return local.version > remote.version ? local : remote;
    }
    
    // Otherwise, use the most recent update
    return localUpdated.isAfter(remoteUpdated) ? local : remote;
  }
  
  /// Create default categories for new users
  static List<Category> createDefaults({String? userId}) {
    const colors = AppColors.categoryColors;
    
    return ExpenseCategories.defaultCategories.asMap().entries.map((entry) {
      final index = entry.key;
      final categoryName = entry.value;
      
      return Category(
        userId: userId,
        name: categoryName,
        color: '#${colors[index % colors.length].value.toRadixString(16).substring(2)}',
        icon: _getIconForCategory(categoryName),
        syncStatus: SyncStatus.pending,
      );
    }).toList();
  }
  
  /// Get appropriate icon for category name
  static String _getIconForCategory(String categoryName) {
    switch (categoryName) {
      case ExpenseCategories.food:
        return 'restaurant';
      case ExpenseCategories.transportation:
        return 'directions_car';
      case ExpenseCategories.shopping:
        return 'shopping_bag';
      case ExpenseCategories.entertainment:
        return 'movie';
      case ExpenseCategories.health:
        return 'local_hospital';
      case ExpenseCategories.education:
        return 'school';
      case ExpenseCategories.travel:
        return 'flight';
      case ExpenseCategories.utilities:
        return 'electrical_services';
      case ExpenseCategories.groceries:
        return 'local_grocery_store';
      case ExpenseCategories.other:
      default:
        return 'category';
    }
  }
  
  @override
  String toString() {
    return 'Category(uuid: $uuid, name: $name, color: $color, '
           'syncStatus: $syncStatus, version: $version)';
  }
  
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Category && other.uuid == uuid;
  }
  
  @override
  int get hashCode => uuid.hashCode;
}