import 'package:isar/isar.dart';
import 'package:uuid/uuid.dart';

part 'settings.g.dart';

/// App settings model for user preferences
/// 
/// Stores user preferences like theme, currency, sync settings, etc.
/// These settings are user-specific and sync across devices.
@collection
class Settings {
  Id id = Isar.autoIncrement;
  
  @Index(unique: true)
  String uuid = '';
  
  String? userId;
  
  // Appearance settings
  bool isDarkMode = false;
  String currency = 'USD';
  
  // Sync settings
  bool enableCloudSync = true;
  String backend = 'supabase'; // 'supabase' or 'firebase'
  bool enableAutoSync = true;
  
  // Notification settings
  bool enableNotifications = true;
  bool enableReminderNotifications = false;
  int reminderHour = 20; // 8 PM default
  
  // Privacy settings
  bool enableAnalytics = false;
  bool enableCrashReporting = false;
  
  // Feature flags
  bool enableAttachments = true;
  bool enableOfflineMode = true;
  
  DateTime? createdAt;
  DateTime? updatedAt;
  
  /// Default constructor
  Settings({
    this.uuid = '',
    this.userId,
    this.isDarkMode = false,
    this.currency = 'USD',
    this.enableCloudSync = true,
    this.backend = 'supabase',
    this.enableAutoSync = true,
    this.enableNotifications = true,
    this.enableReminderNotifications = false,
    this.reminderHour = 20,
    this.enableAnalytics = false,
    this.enableCrashReporting = false,
    this.enableAttachments = true,
    this.enableOfflineMode = true,
    this.createdAt,
    this.updatedAt,
  }) {
    if (uuid.isEmpty) {
      this.uuid = const Uuid().v4();
    }
    if (createdAt == null) {
      this.createdAt = DateTime.now();
    }
    if (updatedAt == null) {
      this.updatedAt = DateTime.now();
    }
  }
  
  /// Create a copy of these settings with updated fields
  Settings copyWith({
    String? uuid,
    String? userId,
    bool? isDarkMode,
    String? currency,
    bool? enableCloudSync,
    String? backend,
    bool? enableAutoSync,
    bool? enableNotifications,
    bool? enableReminderNotifications,
    int? reminderHour,
    bool? enableAnalytics,
    bool? enableCrashReporting,
    bool? enableAttachments,
    bool? enableOfflineMode,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    final newSettings = Settings(
      uuid: uuid ?? this.uuid,
      userId: userId ?? this.userId,
      isDarkMode: isDarkMode ?? this.isDarkMode,
      currency: currency ?? this.currency,
      enableCloudSync: enableCloudSync ?? this.enableCloudSync,
      backend: backend ?? this.backend,
      enableAutoSync: enableAutoSync ?? this.enableAutoSync,
      enableNotifications: enableNotifications ?? this.enableNotifications,
      enableReminderNotifications: enableReminderNotifications ?? this.enableReminderNotifications,
      reminderHour: reminderHour ?? this.reminderHour,
      enableAnalytics: enableAnalytics ?? this.enableAnalytics,
      enableCrashReporting: enableCrashReporting ?? this.enableCrashReporting,
      enableAttachments: enableAttachments ?? this.enableAttachments,
      enableOfflineMode: enableOfflineMode ?? this.enableOfflineMode,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
    newSettings.id = id;
    return newSettings;
  }
  
  /// Update settings and mark as modified
  Settings update({
    bool? isDarkMode,
    String? currency,
    bool? enableCloudSync,
    String? backend,
    bool? enableAutoSync,
    bool? enableNotifications,
    bool? enableReminderNotifications,
    int? reminderHour,
    bool? enableAnalytics,
    bool? enableCrashReporting,
    bool? enableAttachments,
    bool? enableOfflineMode,
  }) {
    return copyWith(
      isDarkMode: isDarkMode,
      currency: currency,
      enableCloudSync: enableCloudSync,
      backend: backend,
      enableAutoSync: enableAutoSync,
      enableNotifications: enableNotifications,
      enableReminderNotifications: enableReminderNotifications,
      reminderHour: reminderHour,
      enableAnalytics: enableAnalytics,
      enableCrashReporting: enableCrashReporting,
      enableAttachments: enableAttachments,
      enableOfflineMode: enableOfflineMode,
      updatedAt: DateTime.now(),
    );
  }
  
  /// Convert to JSON for storage/sync
  Map<String, dynamic> toJson() {
    return {
      'id': uuid,
      'user_id': userId,
      'is_dark_mode': isDarkMode,
      'currency': currency,
      'enable_cloud_sync': enableCloudSync,
      'backend': backend,
      'enable_auto_sync': enableAutoSync,
      'enable_notifications': enableNotifications,
      'enable_reminder_notifications': enableReminderNotifications,
      'reminder_hour': reminderHour,
      'enable_analytics': enableAnalytics,
      'enable_crash_reporting': enableCrashReporting,
      'enable_attachments': enableAttachments,
      'enable_offline_mode': enableOfflineMode,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }
  
  /// Create from JSON
  static Settings fromJson(Map<String, dynamic> json) {
    return Settings(
      uuid: json['id'] as String? ?? const Uuid().v4(),
      userId: json['user_id'] as String?,
      isDarkMode: json['is_dark_mode'] as bool? ?? false,
      currency: json['currency'] as String? ?? 'USD',
      enableCloudSync: json['enable_cloud_sync'] as bool? ?? true,
      backend: json['backend'] as String? ?? 'supabase',
      enableAutoSync: json['enable_auto_sync'] as bool? ?? true,
      enableNotifications: json['enable_notifications'] as bool? ?? true,
      enableReminderNotifications: json['enable_reminder_notifications'] as bool? ?? false,
      reminderHour: json['reminder_hour'] as int? ?? 20,
      enableAnalytics: json['enable_analytics'] as bool? ?? false,
      enableCrashReporting: json['enable_crash_reporting'] as bool? ?? false,
      enableAttachments: json['enable_attachments'] as bool? ?? true,
      enableOfflineMode: json['enable_offline_mode'] as bool? ?? true,
      createdAt: json['created_at'] != null 
          ? DateTime.parse(json['created_at'] as String)
          : DateTime.now(),
      updatedAt: json['updated_at'] != null 
          ? DateTime.parse(json['updated_at'] as String)
          : DateTime.now(),
    );
  }
  
  /// Create default settings for new users
  static Settings createDefault({String? userId}) {
    return Settings(
      userId: userId,
      isDarkMode: false,
      currency: 'USD',
      enableCloudSync: true,
      backend: 'supabase',
      enableAutoSync: true,
      enableNotifications: true,
      enableReminderNotifications: false,
      reminderHour: 20,
      enableAnalytics: false,
      enableCrashReporting: false,
      enableAttachments: true,
      enableOfflineMode: true,
    );
  }
  
  /// Validate settings values
  bool validate() {
    // Validate currency code
    if (!RegExp(r'^[A-Z]{3}$').hasMatch(currency)) {
      return false;
    }
    
    // Validate backend
    if (!['supabase', 'firebase'].contains(backend)) {
      return false;
    }
    
    // Validate reminder hour
    if (reminderHour < 0 || reminderHour > 23) {
      return false;
    }
    
    return true;
  }
  
  @override
  String toString() {
    return 'Settings(uuid: $uuid, userId: $userId, isDarkMode: $isDarkMode, '
           'currency: $currency, enableCloudSync: $enableCloudSync, '
           'backend: $backend)';
  }
  
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Settings && other.uuid == uuid;
  }
  
  @override
  int get hashCode => uuid.hashCode;
}