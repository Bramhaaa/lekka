import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/configs.dart';
import 'core/constants.dart';
import 'providers/auth_providers.dart';
import 'providers/settings_providers.dart';
import 'ui/screens/home_screen.dart';
import 'ui/screens/auth_screen.dart';

/// Main app widget that sets up routing and theming
/// 
/// This widget manages:
/// - Theme configuration (light/dark mode)
/// - Authentication state routing
/// - Global app configuration
class LekkaApp extends ConsumerWidget {
  const LekkaApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settingsAsync = ref.watch(settingsProvider);
    final authState = ref.watch(authStateProvider);

    return settingsAsync.when(
      data: (settings) => MaterialApp(
        title: AppConfig.appName,
        debugShowCheckedModeBanner: AppConfig.debugMode,
        
        // Theme configuration based on user settings
        theme: _buildLightTheme(),
        darkTheme: _buildDarkTheme(),
        themeMode: settings.isDarkMode ? ThemeMode.dark : ThemeMode.light,
        
        // Routing based on authentication state
        home: _buildHomeScreen(authState),
        
        // Global configuration
        builder: (context, child) {
          return MediaQuery(
            // Ensure consistent text scaling
            data: MediaQuery.of(context).copyWith(
              textScaler: TextScaler.linear(
                MediaQuery.of(context).textScaler.scale(1.0).clamp(0.8, 1.3),
              ),
            ),
            child: child!,
          );
        },
      ),
      
      // Loading state while settings are being loaded
      loading: () => MaterialApp(
        title: AppConfig.appName,
        theme: _buildLightTheme(),
        home: const Scaffold(
          body: Center(
            child: CircularProgressIndicator(),
          ),
        ),
      ),
      
      // Error state if settings fail to load
      error: (error, stack) => MaterialApp(
        title: AppConfig.appName,
        theme: _buildLightTheme(),
        home: Scaffold(
          body: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.error_outline,
                  size: 64,
                  color: Colors.red,
                ),
                const SizedBox(height: 16),
                Text(
                  'Failed to load app settings',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  error.toString(),
                  style: Theme.of(context).textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => ref.refresh(settingsProvider),
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Determine which screen to show based on authentication state
  Widget _buildHomeScreen(AsyncValue<AuthUser?> authState) {
    return authState.when(
      data: (user) {
        // If authentication is disabled, go directly to home
        if (!AppConfig.enableAuthentication) {
          return const HomeScreen();
        }
        
        // If authentication is enabled, check if user is signed in
        return user != null ? const HomeScreen() : const AuthScreen();
      },
      loading: () => const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      ),
      error: (error, stack) => Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline,
                size: 64,
                color: Colors.red,
              ),
              const SizedBox(height: 16),
              const Text('Authentication Error'),
              const SizedBox(height: 8),
              Text(
                error.toString(),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Build light theme with Material 3 design
  ThemeData _buildLightTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      
      // Color scheme
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.light,
      ),
      
      // App bar theme
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 4,
      ),
      
      // Card theme
      cardTheme: CardTheme(
        elevation: AppConfig.cardElevation,
        margin: const EdgeInsets.symmetric(
          horizontal: AppConfig.defaultPadding,
          vertical: 8,
        ),
      ),
      
      // FAB theme
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      
      // Input decoration theme
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        filled: true,
      ),
      
      // List tile theme
      listTileTheme: const ListTileThemeData(
        contentPadding: EdgeInsets.symmetric(
          horizontal: AppConfig.defaultPadding,
          vertical: 8,
        ),
      ),
    );
  }

  /// Build dark theme with Material 3 design
  ThemeData _buildDarkTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      
      // Color scheme
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.dark,
      ),
      
      // App bar theme
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        elevation: 0,
        scrolledUnderElevation: 4,
      ),
      
      // Card theme
      cardTheme: CardTheme(
        elevation: AppConfig.cardElevation,
        margin: const EdgeInsets.symmetric(
          horizontal: AppConfig.defaultPadding,
          vertical: 8,
        ),
      ),
      
      // FAB theme
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        elevation: 6,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      
      // Input decoration theme
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        filled: true,
      ),
      
      // List tile theme
      listTileTheme: const ListTileThemeData(
        contentPadding: EdgeInsets.symmetric(
          horizontal: AppConfig.defaultPadding,
          vertical: 8,
        ),
      ),
    );
  }
}