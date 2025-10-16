import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter/services.dart';

import 'app.dart';
import 'core/configs.dart';
import 'data/local/isar_provider.dart';

/// Entry point of the Lekka expense management app.
/// 
/// This app follows offline-first architecture with cloud sync capabilities.
/// It uses Riverpod for state management and Isar for local database.
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Load environment variables
  await dotenv.load(fileName: ".env");
  
  // Initialize app configuration
  await AppConfig.initialize();
  
  // Initialize local database
  await IsarProvider.initialize();
  
  // Set preferred orientations (mainly portrait for mobile)
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Run the app with Riverpod provider scope
  runApp(
    const ProviderScope(
      child: LekkaApp(),
    ),
  );
}
