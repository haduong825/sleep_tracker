import 'package:supabase_flutter/supabase_flutter.dart';

/// Remote data source for Authentication using Supabase
class AuthRemoteDataSource {
  final SupabaseClient client;

  AuthRemoteDataSource(this.client);

  /// Sign up new user
  Future<User> signUp({
    required String email,
    required String password,
    required String name,
  }) async {
    final response = await client.auth.signUp(
      email: email,
      password: password,
      data: {'name': name},
    );

    if (response.user == null) {
      throw Exception('Sign up failed');
    }

    return response.user!;
  }

  /// Sign in existing user
  Future<User> signIn({
    required String email,
    required String password,
  }) async {
    final response = await client.auth.signInWithPassword(
      email: email,
      password: password,
    );

    if (response.user == null) {
      throw Exception('Sign in failed');
    }

    return response.user!;
  }

  /// Sign out current user
  Future<void> signOut() async {
    await client.auth.signOut();
  }

  /// Get current user
  Future<User?> getCurrentUser() async {
    return client.auth.currentUser;
  }

  /// Check if user is authenticated
  Future<bool> isAuthenticated() async {
    return client.auth.currentSession != null;
  }

  /// Reset password
  Future<void> resetPassword(String email) async {
    await client.auth.resetPasswordForEmail(email);
  }

  /// Get auth state changes stream
  Stream<AuthState> authStateChanges() {
    return client.auth.onAuthStateChange;
  }

  /// Refresh session
  Future<Session?> refreshSession() async {
    final response = await client.auth.refreshSession();
    return response.session;
  }

  /// Get current session
  Future<Session?> getCurrentSession() async {
    return client.auth.currentSession;
  }
}
