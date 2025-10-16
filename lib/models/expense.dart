import 'package:isar/isar.dart';
import 'package:uuid/uuid.dart';

import '../core/constants.dart';

part 'expense.g.dart';

/// Expense model with offline-first sync capabilities
/// 
/// This model represents an expense entry with full CRUD operations,
/// sync status tracking, and conflict resolution support.
@collection
class Expense {
  Id id = Isar.autoIncrement;
  
  @Index(unique: true)
  String uuid = '';
  
  @Index()
  String? userId;
  
  String title = '';
  double amount = 0.0;
  String currency = 'USD';
  
  @Index()
  String? categoryId;
  
  @Index()
  DateTime? date;
  
  String? notes;
  String? attachmentUrl;
  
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
  Expense({
    this.uuid = '',
    this.userId,
    this.title = '',
    this.amount = 0.0,
    this.currency = 'USD',
    this.categoryId,
    this.date,
    this.notes,
    this.attachmentUrl,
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
    if (title.isEmpty) {
      this.title = 'Untitled Expense';
    }
    if (date == null) {
      this.date = DateTime.now();
    }
    if (createdAt == null) {
      this.createdAt = DateTime.now();
    }
    if (updatedAt == null) {
      this.updatedAt = DateTime.now();
    }
  }
  
  /// Create a copy of this expense with updated fields
  Expense copyWith({
    String? uuid,
    String? userId,
    String? title,
    double? amount,
    String? currency,
    String? categoryId,
    DateTime? date,
    String? notes,
    String? attachmentUrl,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
    SyncStatus? syncStatus,
    int? version,
    String? originDeviceId,
    String? remoteId,
    DateTime? lastSyncAt,
  }) {
    final newExpense = Expense(
      uuid: uuid ?? this.uuid,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      amount: amount ?? this.amount,
      currency: currency ?? this.currency,
      categoryId: categoryId ?? this.categoryId,
      date: date ?? this.date,
      notes: notes ?? this.notes,
      attachmentUrl: attachmentUrl ?? this.attachmentUrl,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      syncStatus: syncStatus ?? this.syncStatus,
      version: version ?? this.version,
      originDeviceId: originDeviceId ?? this.originDeviceId,
      remoteId: remoteId ?? this.remoteId,
      lastSyncAt: lastSyncAt ?? this.lastSyncAt,
    );
    newExpense.id = id;
    return newExpense;
  }
  
  /// Create an expense for local creation (increments version and sets sync status)
  Expense markForSync() {
    return copyWith(
      updatedAt: DateTime.now(),
      syncStatus: SyncStatus.pending,
      version: version + 1,
    );
  }
  
  /// Mark expense as successfully synced
  Expense markSynced({String? remoteId}) {
    return copyWith(
      syncStatus: SyncStatus.synced,
      remoteId: remoteId ?? this.remoteId,
      lastSyncAt: DateTime.now(),
    );
  }
  
  /// Mark expense as having sync conflict
  Expense markConflict() {
    return copyWith(
      syncStatus: SyncStatus.conflict,
    );
  }
  
  /// Mark expense as sync failed
  Expense markSyncFailed() {
    return copyWith(
      syncStatus: SyncStatus.failed,
    );
  }
  
  /// Mark expense as currently syncing
  Expense markSyncing() {
    return copyWith(
      syncStatus: SyncStatus.syncing,
    );
  }
  
  /// Soft delete this expense
  Expense softDelete() {
    return copyWith(
      deletedAt: DateTime.now(),
      updatedAt: DateTime.now(),
      syncStatus: SyncStatus.pending,
      version: version + 1,
    );
  }
  
  /// Check if this expense is deleted
  bool get isDeleted => deletedAt != null;
  
  /// Check if this expense needs sync
  bool get needsSync => syncStatus == SyncStatus.pending || syncStatus == SyncStatus.failed;
  
  /// Check if this expense is currently syncing
  bool get isSyncing => syncStatus == SyncStatus.syncing;
  
  /// Check if this expense has a conflict
  bool get hasConflict => syncStatus == SyncStatus.conflict;
  
  /// Get formatted amount with currency symbol
  String get formattedAmount {
    final symbol = Currencies.getSymbol(currency);
    return '$symbol${amount.toStringAsFixed(2)}';
  }
  
  /// Convert to JSON for API calls
  Map<String, dynamic> toJson() {
    return {
      'id': remoteId ?? uuid,
      'user_id': userId,
      'title': title,
      'amount': amount,
      'currency': currency,
      'category_id': categoryId,
      'date': date?.toIso8601String(),
      'notes': notes,
      'attachment_url': attachmentUrl,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
      'deleted_at': deletedAt?.toIso8601String(),
      'version': version,
      'origin_device_id': originDeviceId,
    };
  }
  
  /// Create from JSON (API response)
  static Expense fromJson(Map<String, dynamic> json) {
    return Expense(
      uuid: json['local_id'] as String? ?? const Uuid().v4(),
      userId: json['user_id'] as String?,
      title: json['title'] as String? ?? '',
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      currency: json['currency'] as String? ?? 'USD',
      categoryId: json['category_id'] as String?,
      date: json['date'] != null ? DateTime.parse(json['date'] as String) : null,
      notes: json['notes'] as String?,
      attachmentUrl: json['attachment_url'] as String?,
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
  /// Uses last-writer-wins with version as tiebreaker
  static Expense resolveConflict(Expense local, Expense remote) {
    final localUpdated = local.updatedAt;
    final remoteUpdated = remote.updatedAt;
    
    if (localUpdated == null || remoteUpdated == null) {
      // If one has no timestamp, prefer the one with timestamp
      return localUpdated != null ? local : remote;
    }
    
    // If timestamps are equal, use version as tiebreaker
    if (localUpdated.isAtSameMomentAs(remoteUpdated)) {
      return local.version > remote.version ? local : remote;
    }
    
    // Otherwise, use the most recent update
    return localUpdated.isAfter(remoteUpdated) ? local : remote;
  }
  
  @override
  String toString() {
    final dateStr = date?.toIso8601String().split('T')[0] ?? 'no date';
    return 'Expense(uuid: $uuid, title: $title, amount: $formattedAmount, '
           'date: $dateStr, syncStatus: $syncStatus, version: $version)';
  }
  
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Expense && other.uuid == uuid;
  }
  
  @override
  int get hashCode => uuid.hashCode;
}