import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';

import '../../models/expense.dart';
import '../../models/category.dart';
import '../../models/settings.dart';
import '../../core/configs.dart';

/// Isar database provider and initialization
/// 
/// This class manages the local Isar database instance and provides
/// a singleton pattern for database access throughout the app.
class IsarProvider {
  static Isar? _instance;
  
  /// Get the current Isar instance
  /// Throws an exception if not initialized
  static Isar get instance {
    if (_instance == null) {
      throw StateError(
        'IsarProvider not initialized. Call IsarProvider.initialize() first.'
      );
    }
    return _instance!;
  }
  
  /// Initialize the Isar database
  /// 
  /// This should be called once at app startup before using any
  /// database operations. It handles migrations and schema setup.
  static Future<void> initialize() async {
    if (_instance != null) {
      return; // Already initialized
    }
    
    try {
      final dir = await getApplicationDocumentsDirectory();
      
      _instance = await Isar.open(
        [
          ExpenseSchema,
          CategorySchema,
          SettingsSchema,
        ],
        directory: dir.path,
        name: 'lekka_db',
        
        // Enable inspector in debug mode
        inspector: AppConfig.debugMode,
      );
      
      // Initialize default data if needed
      await _initializeDefaults();
      
    } catch (e) {
      throw DatabaseException('Failed to initialize database: $e');
    }
  }
  
  /// Close the database connection
  /// Should be called when the app is shutting down
  static Future<void> close() async {
    if (_instance != null) {
      await _instance!.close();
      _instance = null;
    }
  }
  
  /// Initialize default data for new installations
  static Future<void> _initializeDefaults() async {
    try {
      // Check if we have any settings
      final settingsCount = await _instance!.settings.count();
      
      if (settingsCount == 0) {
        // First time setup - create default settings
        final defaultSettings = Settings.createDefault();
        
        await _instance!.writeTxn(() async {
          await _instance!.settings.put(defaultSettings);
        });
      }
      
      // Check if we have any categories
      final categoryCount = await _instance!.categorys.count();
          
      if (categoryCount == 0) {
        // Create default categories
        final defaultCategories = Category.createDefaults();
        
        await _instance!.writeTxn(() async {
          for (final category in defaultCategories) {
            await _instance!.categorys.put(category);
          }
        });
      }
      
    } catch (e) {
      // Log error but don't fail app startup
      if (AppConfig.debugMode) {
        // ignore: avoid_print
        print('Failed to initialize defaults: $e');
      }
    }
  }
}

/// Database exception for initialization and operation errors
class DatabaseException implements Exception {
  final String message;
  
  DatabaseException(this.message);
  
  @override
  String toString() => 'DatabaseException: $message';
}