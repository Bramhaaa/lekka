import 'package:flutter_dotenv/flutter_dotenv.dart';

/// App-wide configuration management
/// 
/// This class manages environment variables and app settings.
/// It supports both Supabase and Firebase backends with feature flags.
class AppConfig {
  static late final AppConfig _instance;
  
  // Supabase Configuration
  static String get supabaseUrl => dotenv.env['SUPABASE_URL'] ?? '';
  static String get supabaseAnonKey => dotenv.env['SUPABASE_ANON_KEY'] ?? '';
  static String get supabaseServiceRoleKey => dotenv.env['SUPABASE_SERVICE_ROLE_KEY'] ?? '';
  
  // Firebase Configuration
  static String get firebaseApiKey => dotenv.env['FIREBASE_API_KEY'] ?? '';
  static String get firebaseProjectId => dotenv.env['FIREBASE_PROJECT_ID'] ?? '';
  static String get firebaseMessagingSenderId => dotenv.env['FIREBASE_MESSAGING_SENDER_ID'] ?? '';
  static String get firebaseAppId => dotenv.env['FIREBASE_APP_ID'] ?? '';
  
  // App Configuration
  static bool get enableAuthentication => 
      dotenv.env['ENABLE_AUTHENTICATION']?.toLowerCase() == 'true';
  static String get defaultBackend => dotenv.env['DEFAULT_BACKEND'] ?? 'supabase';
  static bool get enableCloudSync => 
      dotenv.env['ENABLE_CLOUD_SYNC']?.toLowerCase() == 'true';
  static bool get debugMode => 
      dotenv.env['DEBUG_MODE']?.toLowerCase() == 'true';
  
  // Optional Features
  static bool get enableAnalytics => 
      dotenv.env['ENABLE_ANALYTICS']?.toLowerCase() == 'true';
  static bool get enableNotifications => 
      dotenv.env['ENABLE_NOTIFICATIONS']?.toLowerCase() == 'true';
  static bool get enableAttachments => 
      dotenv.env['ENABLE_ATTACHMENTS']?.toLowerCase() == 'true';
  
  // Backend Type Enum
  static BackendType get backendType {
    switch (defaultBackend.toLowerCase()) {
      case 'firebase':
        return BackendType.firebase;
      case 'supabase':
      default:
        return BackendType.supabase;
    }
  }
  
  // App Constants
  static const String appName = 'Lekka';
  static const String appVersion = '1.0.0';
  static const int databaseVersion = 1;
  static const String defaultCurrency = 'USD';
  
  // Sync Configuration
  static const Duration syncInterval = Duration(minutes: 5);
  static const int maxRetryAttempts = 3;
  static const Duration initialRetryDelay = Duration(seconds: 1);
  static const double retryMultiplier = 2.0;
  static const int maxBatchSize = 100;
  
  // UI Configuration
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const double defaultPadding = 16.0;
  static const double cardElevation = 4.0;
  
  AppConfig._();
  
  /// Initialize the configuration
  /// This should be called once at app startup
  static Future<void> initialize() async {
    _instance = AppConfig._();
    
    // Validate required configuration
    if (enableCloudSync) {
      switch (backendType) {
        case BackendType.supabase:
          if (supabaseUrl.isEmpty || supabaseAnonKey.isEmpty) {
            throw ConfigurationException(
              'Supabase configuration is incomplete. Please check SUPABASE_URL and SUPABASE_ANON_KEY in .env file.'
            );
          }
          break;
        case BackendType.firebase:
          if (firebaseProjectId.isEmpty) {
            throw ConfigurationException(
              'Firebase configuration is incomplete. Please check FIREBASE_PROJECT_ID in .env file.'
            );
          }
          break;
      }
    }
  }
  
  static AppConfig get instance => _instance;
  
  /// Check if the app is properly configured for the selected backend
  static bool get isConfigured {
    if (!enableCloudSync) return true;
    
    switch (backendType) {
      case BackendType.supabase:
        return supabaseUrl.isNotEmpty && supabaseAnonKey.isNotEmpty;
      case BackendType.firebase:
        return firebaseProjectId.isNotEmpty;
    }
  }
}

/// Supported backend types
enum BackendType {
  supabase,
  firebase,
}

/// Configuration exception for invalid or missing config
class ConfigurationException implements Exception {
  final String message;
  
  ConfigurationException(this.message);
  
  @override
  String toString() => 'ConfigurationException: $message';
}