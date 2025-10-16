import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Temporary auth providers
/// 
/// Simple model for authentication state
class AuthUser {
  final String id;
  final String email;
  
  AuthUser({required this.id, required this.email});
}

/// Temporary auth state provider
final authStateProvider = StateProvider<AsyncValue<AuthUser?>>((ref) {
  // Return null user for now (not authenticated)
  return const AsyncValue.data(null);
});

/// Temporary auth service provider
final authServiceProvider = Provider((ref) {
  // Return placeholder auth service
  return AuthService();
});

/// Placeholder auth service
class AuthService {
  Future<AuthUser?> getCurrentUser() async {
    return null;
  }
  
  Future<void> signOut() async {
    // Placeholder
  }
}