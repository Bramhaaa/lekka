import 'package:flutter/material.dart';

/// App-wide constants and enumerations
/// 
/// This file contains all the constant values used throughout the app
/// including colors, dimensions, strings, and enums.

/// App color palette
class AppColors {
  static const Color primary = Color(0xFF2196F3);
  static const Color primaryDark = Color(0xFF1976D2);
  static const Color secondary = Color(0xFF03DAC6);
  static const Color error = Color(0xFFB00020);
  static const Color warning = Color(0xFFFF9800);
  static const Color success = Color(0xFF4CAF50);
  
  // Category colors
  static const List<Color> categoryColors = [
    Color(0xFF2196F3), // Blue
    Color(0xFF4CAF50), // Green
    Color(0xFFFF9800), // Orange
    Color(0xFFE91E63), // Pink
    Color(0xFF9C27B0), // Purple
    Color(0xFFFF5722), // Deep Orange
    Color(0xFF607D8B), // Blue Grey
    Color(0xFF795548), // Brown
    Color(0xFF009688), // Teal
    Color(0xFFCDDC39), // Lime
  ];
}

/// Sync status enumeration
enum SyncStatus {
  pending,
  syncing,
  synced,
  failed,
  conflict,
}

/// Expense categories
class ExpenseCategories {
  static const String food = 'Food & Dining';
  static const String transportation = 'Transportation';
  static const String shopping = 'Shopping';
  static const String entertainment = 'Entertainment';
  static const String health = 'Health & Medical';
  static const String education = 'Education';
  static const String travel = 'Travel';
  static const String utilities = 'Utilities';
  static const String groceries = 'Groceries';
  static const String other = 'Other';
  
  static const List<String> defaultCategories = [
    food,
    transportation,
    shopping,
    entertainment,
    health,
    education,
    travel,
    utilities,
    groceries,
    other,
  ];
}

/// Currency codes and symbols
class Currencies {
  static const String usd = 'USD';
  static const String eur = 'EUR';
  static const String gbp = 'GBP';
  static const String jpy = 'JPY';
  static const String cad = 'CAD';
  static const String aud = 'AUD';
  static const String chf = 'CHF';
  static const String inr = 'INR';
  
  static const Map<String, String> currencySymbols = {
    usd: '\$',
    eur: '€',
    gbp: '£',
    jpy: '¥',
    cad: 'C\$',
    aud: 'A\$',
    chf: 'CHF',
    inr: '₹',
  };
  
  static const List<String> supportedCurrencies = [
    usd, eur, gbp, jpy, cad, aud, chf, inr,
  ];
  
  static String getSymbol(String currencyCode) {
    return currencySymbols[currencyCode] ?? currencyCode;
  }
}

/// Category icons mapping
class CategoryIcons {
  static const Map<String, IconData> icons = {
    ExpenseCategories.food: Icons.restaurant,
    ExpenseCategories.transportation: Icons.directions_car,
    ExpenseCategories.shopping: Icons.shopping_bag,
    ExpenseCategories.entertainment: Icons.movie,
    ExpenseCategories.health: Icons.local_hospital,
    ExpenseCategories.education: Icons.school,
    ExpenseCategories.travel: Icons.flight,
    ExpenseCategories.utilities: Icons.electrical_services,
    ExpenseCategories.groceries: Icons.local_grocery_store,
    ExpenseCategories.other: Icons.category,
  };
  
  static IconData getIcon(String category) {
    return icons[category] ?? Icons.category;
  }
}

/// Animation durations
class AnimationDurations {
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 500);
  static const Duration fab = Duration(milliseconds: 200);
}

/// App dimensions
class Dimensions {
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 32.0;
  
  static const double radiusSmall = 8.0;
  static const double radiusMedium = 12.0;
  static const double radiusLarge = 16.0;
  
  static const double iconSmall = 16.0;
  static const double iconMedium = 24.0;
  static const double iconLarge = 32.0;
  
  static const double fabSize = 56.0;
  static const double minTouchTarget = 48.0;
}

/// String constants
class AppStrings {
  // App
  static const String appName = 'Lekka';
  static const String appDescription = 'Offline-First Expense Management';
  
  // General
  static const String ok = 'OK';
  static const String cancel = 'Cancel';
  static const String save = 'Save';
  static const String delete = 'Delete';
  static const String edit = 'Edit';
  static const String add = 'Add';
  static const String search = 'Search';
  static const String filter = 'Filter';
  static const String export = 'Export';
  static const String share = 'Share';
  static const String retry = 'Retry';
  static const String loading = 'Loading...';
  static const String error = 'Error';
  static const String noData = 'No data available';
  
  // Authentication
  static const String signIn = 'Sign In';
  static const String signOut = 'Sign Out';
  static const String email = 'Email';
  static const String password = 'Password';
  static const String forgotPassword = 'Forgot Password?';
  static const String sendMagicLink = 'Send Magic Link';
  static const String checkEmail = 'Check your email for the magic link';
  
  // Expenses
  static const String expenses = 'Expenses';
  static const String addExpense = 'Add Expense';
  static const String editExpense = 'Edit Expense';
  static const String expenseTitle = 'Title';
  static const String expenseAmount = 'Amount';
  static const String expenseCategory = 'Category';
  static const String expenseDate = 'Date';
  static const String expenseNotes = 'Notes';
  static const String expenseAttachment = 'Attachment';
  static const String totalExpenses = 'Total Expenses';
  static const String monthlyTotal = 'Monthly Total';
  static const String recentExpenses = 'Recent Expenses';
  
  // Categories
  static const String categories = 'Categories';
  static const String addCategory = 'Add Category';
  static const String editCategory = 'Edit Category';
  static const String categoryName = 'Category Name';
  static const String categoryColor = 'Color';
  static const String categoryIcon = 'Icon';
  
  // Settings
  static const String settings = 'Settings';
  static const String appearance = 'Appearance';
  static const String darkMode = 'Dark Mode';
  static const String currency = 'Currency';
  static const String cloudSync = 'Cloud Sync';
  static const String authentication = 'Authentication';
  static const String backend = 'Backend';
  static const String notifications = 'Notifications';
  static const String about = 'About';
  
  // Reports
  static const String reports = 'Reports';
  static const String analytics = 'Analytics';
  static const String dateRange = 'Date Range';
  static const String categoryBreakdown = 'Category Breakdown';
  static const String monthlyTrend = 'Monthly Trend';
  static const String exportCsv = 'Export CSV';
  
  // Sync
  static const String syncStatus = 'Sync Status';
  static const String lastSync = 'Last Sync';
  static const String syncNow = 'Sync Now';
  static const String syncPending = 'Sync Pending';
  static const String syncInProgress = 'Syncing...';
  static const String syncSuccess = 'Sync Successful';
  static const String syncFailed = 'Sync Failed';
  static const String offlineMode = 'Offline Mode';
  static const String conflictResolved = 'Conflict Resolved';
  
  // Errors
  static const String networkError = 'Network error. Please check your connection.';
  static const String serverError = 'Server error. Please try again later.';
  static const String validationError = 'Please check your input.';
  static const String authError = 'Authentication failed.';
  static const String permissionError = 'Permission denied.';
  static const String storageError = 'Storage error.';
  
  // Validation
  static const String requiredField = 'This field is required';
  static const String invalidEmail = 'Please enter a valid email';
  static const String invalidAmount = 'Please enter a valid amount';
  static const String amountTooLarge = 'Amount is too large';
  static const String titleTooLong = 'Title is too long';
  static const String notesTooLong = 'Notes are too long';
}

/// Route names for navigation
class Routes {
  static const String home = '/';
  static const String auth = '/auth';
  static const String addExpense = '/add-expense';
  static const String editExpense = '/edit-expense';
  static const String categories = '/categories';
  static const String reports = '/reports';
  static const String settings = '/settings';
}

/// Database constants
class DatabaseConstants {
  static const String expensesCollection = 'expenses';
  static const String categoriesCollection = 'categories';
  static const String settingsCollection = 'settings';
  static const String auditLogsCollection = 'audit_logs';
  
  // Field names
  static const String id = 'id';
  static const String userId = 'user_id';
  static const String createdAt = 'created_at';
  static const String updatedAt = 'updated_at';
  static const String deletedAt = 'deleted_at';
  static const String syncStatus = 'sync_status';
  static const String version = 'version';
  static const String originDeviceId = 'origin_device_id';
}

/// Regular expressions for validation
class ValidationRegex {
  static final RegExp email = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
  static final RegExp amount = RegExp(r'^\d+(\.\d{1,2})?$');
  static final RegExp currency = RegExp(r'^[A-Z]{3}$');
}