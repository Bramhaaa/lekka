# Lekka - Offline-First Expense Management App

A production-ready Flutter expense management app with offline-first architecture, cloud synchronization, and clean architecture patterns.

## Features

- 📱 **Offline-First**: Works completely offline with Isar local database
- ☁️ **Cloud Sync**: Supabase (primary) and Firebase (optional) backend support
- 🔄 **Real-time Sync**: Automatic conflict resolution and retry mechanisms
- 🎨 **Modern UI**: Material Design with dark/light theme support
- 📊 **Analytics**: Expense reports with charts and CSV export
- 🔐 **Authentication**: Optional email sign-in or local-only mode
- 📸 **Attachments**: Optional image attachments per expense
- 🌐 **Multi-platform**: iOS, Android, Web, Desktop support

## Architecture

The app follows Clean Architecture principles with clear separation of concerns:

```
lib/
├── main.dart                    # App entry point
├── app.dart                     # App configuration
├── core/                        # Core utilities and configs
├── models/                      # Data models (Isar collections)
├── services/                    # Business logic services
├── repositories/                # Data layer abstraction
├── data/                        # Data sources (local/remote)
├── ui/                         # Presentation layer
├── providers/                   # Riverpod state management
└── utils/                      # Helper utilities
```

## Prerequisites

- Flutter SDK >= 3.7.0
- Dart SDK >= 2.19.0
- Android SDK (for Android builds)
- Xcode (for iOS builds on macOS)

## Quick Start

### 1. Clone and Setup

```bash
git clone <repository-url>
cd lekka
flutter pub get
flutter pub run build_runner build
```

### 2. Environment Configuration

Create a `.env` file in the root directory:

```bash
cp .env.example .env
```

Edit `.env` with your backend credentials:

```env
# Supabase Configuration (Primary)
SUPABASE_URL=https://your-project.supabase.co
SUPABASE_ANON_KEY=your-anon-key
SUPABASE_SERVICE_ROLE_KEY=your-service-role-key

# Firebase Configuration (Optional)
FIREBASE_API_KEY=your-firebase-api-key
FIREBASE_PROJECT_ID=your-project-id
FIREBASE_MESSAGING_SENDER_ID=your-sender-id
FIREBASE_APP_ID=your-app-id

# App Configuration
ENABLE_AUTHENTICATION=true
DEFAULT_BACKEND=supabase
ENABLE_CLOUD_SYNC=true
```

### 3. Backend Setup

#### Supabase Setup (Recommended)

1. Create a new Supabase project at [supabase.com](https://supabase.com)
2. Go to Settings > API to get your URL and keys
3. Run the SQL schema provided in the setup section below

#### Firebase Setup (Optional)

1. Create a Firebase project and configure as described in the setup section

### 4. Run the App

```bash
# Development mode
flutter run

# Profile mode (for performance testing)
flutter run --profile

# Release mode
flutter run --release

# Run tests
flutter test
```

## Configuration Options

### Backend Selection

Set `DEFAULT_BACKEND` in `.env`:
- `supabase` (default)
- `firebase`

### Authentication Mode

Set `ENABLE_AUTHENTICATION` in `.env`:
- `true`: Enable user authentication
- `false`: Single-user local mode

### Cloud Sync

Set `ENABLE_CLOUD_SYNC` in `.env`:
- `true`: Enable cloud synchronization
- `false`: Offline-only mode

## Project Structure

```
lib/
├── main.dart                           # App entry point with provider scope
├── app.dart                           # MaterialApp configuration
├── core/
│   ├── configs.dart                   # App configuration and environment
│   ├── constants.dart                 # App constants and enums
│   ├── utils.dart                     # Utility functions
│   └── network_exceptions.dart        # Network error handling
├── models/
│   ├── expense.dart                   # Expense Isar model
│   ├── category.dart                  # Category Isar model
│   ├── settings.dart                  # Settings Isar model
│   └── audit_log.dart                 # Audit log Isar model
├── services/
│   ├── sync_service.dart              # Core sync orchestration
│   ├── cloud_service_supabase.dart    # Supabase backend implementation
│   ├── cloud_service_firestore.dart   # Firebase backend implementation
│   ├── auth_service.dart              # Authentication service
│   └── storage_service.dart           # File storage service
├── repositories/
│   ├── expense_repository.dart        # Expense business logic
│   ├── category_repository.dart       # Category business logic
│   └── settings_repository.dart       # Settings business logic
├── data/
│   ├── local/
│   │   ├── isar_provider.dart         # Isar database setup
│   │   ├── expense_dao.dart           # Local expense operations
│   │   ├── category_dao.dart          # Local category operations
│   │   └── settings_dao.dart          # Local settings operations
│   └── remote/
│       ├── supabase_api.dart          # Supabase API client
│       └── firestore_api.dart         # Firestore API client
├── ui/
│   ├── screens/
│   │   ├── home_screen.dart           # Main dashboard
│   │   ├── add_edit_expense_screen.dart # Expense form
│   │   ├── categories_screen.dart     # Category management
│   │   ├── reports_screen.dart        # Analytics and reports
│   │   ├── settings_screen.dart       # App settings
│   │   └── auth_screen.dart           # Authentication
│   ├── widgets/
│   │   ├── expense_list_item.dart     # Expense list item
│   │   ├── category_chip.dart         # Category selector
│   │   ├── sync_indicator.dart        # Sync status display
│   │   └── common/                    # Reusable widgets
└── providers/
    ├── expense_providers.dart         # Expense state providers
    ├── category_providers.dart        # Category state providers
    ├── sync_providers.dart            # Sync state providers
    └── auth_providers.dart            # Auth state providers
```