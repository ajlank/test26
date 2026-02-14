import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:one_ummah/core/services/firebase/backend_as_a_service.dart';
import 'package:one_ummah/core/services/local_cache_service.dart';

/// Firebase Authentication Service
///
/// Handles all authentication operations using Firebase Auth with Google Sign In.
/// This service follows the BackendAsAService pattern for consistency across the app.
///
/// By separating authentication into its own service, we maintain a clean architecture
/// that can be easily extended or replaced with alternative authentication providers.
class AuthService {
  AuthService({
    required BackendAsAService backendService,
    required LocalCacheService cacheService,
    FirebaseAuth? firebaseAuth,
    GoogleSignIn? googleSignIn,
  }) : _backendService = backendService,
       _cacheService = cacheService,
       _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance,
       _googleSignIn = googleSignIn ?? GoogleSignIn.instance;

  final BackendAsAService _backendService;
  final LocalCacheService _cacheService;
  final FirebaseAuth _firebaseAuth;
  final GoogleSignIn _googleSignIn;

  static Future<void>? _googleSignInInitFuture;

  static const List<String> _googleAuthScopes = <String>[
    'https://www.googleapis.com/auth/userinfo.email',
    'https://www.googleapis.com/auth/userinfo.profile',
  ];

  Future<void> _ensureGoogleSignInInitialized() async {
    _googleSignInInitFuture ??= _googleSignIn.initialize();
    await _googleSignInInitFuture;
  }

  Future<OAuthCredential> _createGoogleCredential() async {
    await _ensureGoogleSignInInitialized();

    if (!_googleSignIn.supportsAuthenticate()) {
      throw AuthException(
        'Google Sign-In is not supported on this platform via authenticate(); '
        'use the platform-specific sign-in UI.',
      );
    }

    late final GoogleSignInAccount googleUser;
    try {
      googleUser = await _googleSignIn.authenticate(scopeHint: _googleAuthScopes);
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        throw AuthException('Google Sign In was cancelled');
      }
      throw AuthException('Google Sign In failed: ${e.code} - ${e.description}');
    }

    final String? idToken = googleUser.authentication.idToken;

    String? accessToken;
    try {
      final GoogleSignInClientAuthorization? existingAuthorization =
          await googleUser.authorizationClient.authorizationForScopes(
            _googleAuthScopes,
          );
      final GoogleSignInClientAuthorization authorization =
          existingAuthorization ??
          await googleUser.authorizationClient.authorizeScopes(_googleAuthScopes);
      accessToken = authorization.accessToken;
    } on GoogleSignInException {
      // Firebase can authenticate using an ID token alone on most platforms.
      // If access token acquisition fails, fall back to ID token only.
      accessToken = null;
    }

    if (idToken == null && accessToken == null) {
      throw AuthException('Failed to retrieve Google authentication tokens');
    }

    return GoogleAuthProvider.credential(
      accessToken: accessToken,
      idToken: idToken,
    );
  }

  /// Sign in using Google Sign In and Firebase Authentication
  ///
  /// Returns the user ID on successful sign in.
  /// Throws [AuthException] if sign in fails.
  Future<String> signIn() async {
    try {
      // Check if already signed in
      if (_firebaseAuth.currentUser != null) {
        final userId = _firebaseAuth.currentUser!.uid;
        final email = _firebaseAuth.currentUser!.email;
        await _onSignInSuccess(userId, email);
        return userId;
      }

      // Create Firebase credential via Google Sign-In.
      final OAuthCredential credential = await _createGoogleCredential();

      // Sign in to Firebase with Google credential
      final UserCredential userCredential = await _firebaseAuth
          .signInWithCredential(credential);

      final User? user = userCredential.user;
      if (user == null) {
        throw AuthException('Failed to sign in with Google');
      }

      await _onSignInSuccess(user.uid, user.email);

      return user.uid;
    } on FirebaseAuthException catch (e) {
      throw AuthException('Firebase Auth Error: ${e.code} - ${e.message}');
    } on AuthException {
      rethrow;
    } catch (e) {
      throw AuthException('Sign in failed: $e');
    }
  }

  /// Handle successful sign in by caching user email and setting it in backend service
  Future<void> _onSignInSuccess(String userId, String? email) async {
    // Store user ID in local cache
    await _cacheService.saveData<String>(key: CacheKeys.userId, value: userId);

    // Store user email in local cache
    if (email != null && email.isNotEmpty) {
      await _cacheService.saveData<String>(
        key: CacheKeys.userEmail,
        value: email,
      );
    }

    // Set user email in backend service for Firestore operations (uses email as doc ID)
    if (email != null && email.isNotEmpty) {
      _backendService.setUserEmail(email);
    }
  }

  /// Sign out from both Firebase and Google
  Future<void> signOut() async {
    await _ensureGoogleSignInInitialized();
    await _googleSignIn.signOut();
    await _firebaseAuth.signOut();

    // Clear cached user ID
    await _cacheService.saveData<String>(key: CacheKeys.userId, value: '');
  }

  /// Check if user is currently authenticated
  bool get isAuthenticated {
    return _firebaseAuth.currentUser != null;
  }

  /// Get the current user's ID
  ///
  /// Returns null if no user is signed in.
  String? get currentUserId {
    return _firebaseAuth.currentUser?.uid;
  }

  /// Get the current user's email
  ///
  /// Returns null if no user is signed in.
  String? get currentUserEmail {
    return _firebaseAuth.currentUser?.email;
  }

  /// Get the current user's display name
  ///
  /// Returns null if no user is signed in.
  String? get currentUserDisplayName {
    return _firebaseAuth.currentUser?.displayName;
  }

  /// Get the current user's photo URL
  ///
  /// Returns null if no user is signed in or no photo available.
  String? get currentUserPhotoUrl {
    return _firebaseAuth.currentUser?.photoURL;
  }

  /// Stream of authentication state changes
  ///
  /// Emits the current [User] when auth state changes (sign in/sign out).
  /// Emits null when user signs out.
  Stream<User?> get authStateChanges {
    return _firebaseAuth.authStateChanges();
  }

  /// Stream of user changes (includes profile updates)
  ///
  /// More comprehensive than [authStateChanges], also triggers on profile updates.
  Stream<User?> get userChanges {
    return _firebaseAuth.userChanges();
  }

  /// Initialize auth state from cache
  ///
  /// Call this on app startup to restore user session and set backend service userId.
  Future<void> initializeFromCache() async {
    final cachedUserId = _cacheService.getData<String>(key: CacheKeys.userId);

    if (cachedUserId != null && cachedUserId.isNotEmpty) {
      // Verify Firebase still has the user
      if (_firebaseAuth.currentUser != null) {
        final email = _firebaseAuth.currentUser!.email;
        if (email != null && email.isNotEmpty) {
          _backendService.setUserEmail(email);
        }
      } else {
        // Clear invalid cached userId
        await _cacheService.saveData<String>(key: CacheKeys.userId, value: '');
      }
    }
  }

  /// Delete user account
  ///
  /// This will delete the user from Firebase Auth.
  /// Make sure to handle data cleanup separately before calling this.
  Future<void> deleteAccount() async {
    final user = _firebaseAuth.currentUser;
    if (user == null) {
      throw AuthException('No user is signed in');
    }

    await user.delete();

    // Clear cached user ID
    await _cacheService.saveData<String>(key: CacheKeys.userId, value: '');
  }

  /// Re-authenticate user (required for sensitive operations like account deletion)
  ///
  /// Returns true if re-authentication was successful.
  Future<bool> reauthenticate() async {
    final user = _firebaseAuth.currentUser;
    if (user == null) return false;

    late final OAuthCredential credential;
    try {
      credential = await _createGoogleCredential();
    } on AuthException {
      return false;
    }

    try {
      await user.reauthenticateWithCredential(credential);
      return true;
    } catch (e) {
      return false;
    }
  }
}

/// Exception thrown when authentication operations fail
class AuthException implements Exception {
  AuthException(this.message);

  final String message;

  @override
  String toString() => 'AuthException: $message';
}
