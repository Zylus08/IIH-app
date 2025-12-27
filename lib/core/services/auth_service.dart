import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter/foundation.dart';
import 'dart:async';

class AuthService extends ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn.instance;
  
  User? get currentUser => _auth.currentUser;
  bool get isSignedIn => _auth.currentUser != null;

  AuthService() {
    // Listen to auth state changes
    _auth.authStateChanges().listen((User? user) {
      debugPrint('Auth state changed: ${user?.email ?? 'No user'}');
      notifyListeners();
    });
  }

  /// Sign in with Google using the new event-based API
  Future<UserCredential?> signInWithGoogle() async {
    try {
      debugPrint('Starting Google Sign-In process...');
      
      // Check if user is already signed in
      if (_auth.currentUser != null) {
        debugPrint('User already signed in: ${_auth.currentUser!.email}');
        return null; // Already signed in
      }

      // Use a Completer to handle the async event-based authentication
      final completer = Completer<UserCredential?>();
      
      // Listen to authentication events
      late final StreamSubscription sub;
      sub = _googleSignIn.authenticationEvents.listen((event) async {
        if (event is GoogleSignInAuthenticationEventSignIn) {
          final user = event.user;
          final googleAuth = user.authentication;
          final idToken = googleAuth.idToken;
          
          if (idToken == null) {
            await sub.cancel();
            completer.complete(null);
            return;
          }
          
          final credential = GoogleAuthProvider.credential(
            idToken: idToken,
          );
          
          try {
            final userCredential = await _auth.signInWithCredential(credential);
            await sub.cancel();
            completer.complete(userCredential);
          } catch (e) {
            await sub.cancel();
            completer.completeError(e);
          }
        }
      });
      
      // Trigger the authentication flow
      await _googleSignIn.authenticate();
      
      return await completer.future;
    } catch (e) {
      debugPrint('Error signing in with Google: $e');
      rethrow;
    }
  }
  

  /// Sign out
  Future<void> signOut() async {
    try {
      // Sign out from Firebase
      await _auth.signOut();
      
      // Sign out from Google
      await _googleSignIn.signOut();
    } catch (e) {
      debugPrint('Error signing out: $e');
      rethrow;
    }
  }

  /// Check if user is already signed in (for app startup)
  Future<bool> isUserSignedIn() async {
    try {
      // Check if there's a current user in Firebase
      final user = _auth.currentUser;
      if (user != null) {
        return true;
      }

      // For the new API, we can't use signInSilently directly
      // Instead, we'll rely on Firebase Auth's persistence
      // The user should remain signed in if they were previously authenticated
      return false;
    } catch (e) {
      debugPrint('Error checking sign-in status: $e');
      return false;
    }
  }

  /// Get current user info
  Map<String, String?> getUserInfo() {
    final user = _auth.currentUser;
    if (user == null) {
      return {
        'name': null,
        'email': null,
        'photoUrl': null,
      };
    }

    return {
      'name': user.displayName,
      'email': user.email,
      'photoUrl': user.photoURL,
    };
  }

    /// Delete the current user's account from Firebase
    Future<void> deleteAccount() async {
      try {
        final user = _auth.currentUser;
        if (user != null) {
          await user.delete();
        }
      } catch (e) {
        debugPrint('Error deleting account: $e');
        rethrow;
      }
    }
} 