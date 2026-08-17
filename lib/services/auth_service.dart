import 'package:firebase_auth/firebase_auth.dart' as fb_auth;
import '../models/user_model.dart';
import 'firestore_bootstrap_service.dart';

/// Service class for handling authentication using Firebase Auth.
/// Provides methods for signing up, signing in, signing out, and listening to auth state changes.
/// Integrates with the custom User model for app-specific user data.

class AuthService {
  AuthService({
    fb_auth.FirebaseAuth? firebaseAuth,
    FirestoreBootstrapService? bootstrapService,
  })  : _firebaseAuth = firebaseAuth ?? fb_auth.FirebaseAuth.instance,
        _bootstrapService = bootstrapService ?? FirestoreBootstrapService();

  final fb_auth.FirebaseAuth _firebaseAuth;
  final FirestoreBootstrapService _bootstrapService;

  /// Getter for the current Firebase user.
  /// Returns the raw Firebase User object if authenticated, null otherwise.
  fb_auth.User? get firebaseUser => _firebaseAuth.currentUser;

  /// Getter for the current app User model.
  /// Converts the Firebase user to our custom User model if authenticated.
  User? get currentUser {
    final fbUser = firebaseUser;
    if (fbUser == null) return null;
    return User.fromFirebase(fbUser);
  }

  /// Signs up a new user with email and password.
  /// Creates a new account in Firebase Auth and returns the User model.
  Future<User?> signUpWithEmail({
    required String email,
    required String password,
    String? displayName,
    String? username,
  }) async {
    final credential = await _firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final fbUser = credential.user;
    if (fbUser == null) return null;

    try {
      if (displayName != null && displayName.trim().isNotEmpty) {
        await fbUser.updateDisplayName(displayName.trim());
      }

      await _bootstrapService.bootstrapNewUser(
        uid: fbUser.uid,
        email: fbUser.email ?? email,
        phoneNumber: fbUser.phoneNumber,
        displayName: displayName,
        username: username,
        photoURL: fbUser.photoURL,
      );
    } catch (e) {
      // Avoid leaving an auth user without the expected Firestore documents.
      try {
        await fbUser.delete();
      } catch (_) {}
      rethrow;
    }

    return User.fromFirebase(fbUser);
  }

  /// Signs in an existing user with email and password.
  /// Authenticates the user with Firebase Auth and returns the User model.
  Future<User?> signInWithEmail({
    required String email,
    required String password,
  }) async {
    final credential = await _firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return User.fromFirebase(credential.user!);
  }

  /// Signs out the current user.
  /// Ends the current authentication session.
  Future<void> signOut() async {
    await _firebaseAuth.signOut();
  }

  /// Stream of authentication state changes.
  /// Emits the current User model whenever the auth state changes (login, logout, etc.).
  Stream<User?> authStateChanges() {
    return _firebaseAuth.authStateChanges().map((fbUser) {
      if (fbUser == null) return null;
      return User.fromFirebase(fbUser);
    });
  }
}
