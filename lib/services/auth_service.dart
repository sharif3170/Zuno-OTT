import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:zuno/models/user_model.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart' show PlatformException;
import 'package:firebase_storage/firebase_storage.dart';
import 'dart:io';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  late final GoogleSignIn _googleSignIn;

  AuthService() {
    // Initialize Google Sign-In with proper configuration for mobile
    if (!kIsWeb) {
      _googleSignIn = GoogleSignIn(
        scopes: ['email', 'profile'],
        // Force fresh sign-in each time to avoid disconnect issues
        signInOption: SignInOption.standard,
      );
    } else {
      // For web, initialize without parameters
      _googleSignIn = GoogleSignIn();
    }
  }

  // Get current user
  User? getCurrentUser() {
    return _auth.currentUser;
  }

  // Sign in with email and password
  Future<UserModel?> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      UserCredential result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      User? user = result.user;

      if (user != null) {
        return UserModel(
          name: user.displayName ?? 'User',
          email: user.email ?? '',
          uid: user.uid,
        );
      }
    } catch (e) {
      print('Sign in error: $e');
      rethrow;
    }
    return null;
  }

  // Register with email and password
  Future<UserModel?> registerWithEmailAndPassword(
    String name,
    String email,
    String password,
  ) async {
    try {
      UserCredential result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      User? user = result.user;

      if (user != null) {
        // Update user profile with display name
        await user.updateDisplayName(name);

        // Send email verification
        try {
          await user.sendEmailVerification();
          print('Verification email sent to: ${user.email}');
        } catch (verificationError) {
          print('Failed to send verification email: $verificationError');
          // Don't throw here - we still want to allow the user to register
          // They can manually request verification later
        }

        return UserModel(
          name: user.displayName ?? name,
          email: user.email ?? '',
          uid: user.uid,
        );
      }
    } on FirebaseAuthException catch (e) {
      print('Registration error: $e');

      // Handle the specific case where email exists but account might be deleted
      if (e.code == 'email-already-in-use') {
        // Try to get the user to check if the account is disabled/soft-deleted
        try {
          // Attempt to sign in to check account status
          UserCredential credential = await _auth.signInWithEmailAndPassword(
            email: email,
            password: password,
          );

          User user = credential.user!;

          // If we can sign in successfully, the account exists
          // Delete the existing account and then create a new one
          await user.delete();

          // Now try to create the new account
          UserCredential newResult = await _auth.createUserWithEmailAndPassword(
            email: email,
            password: password,
          );

          User? newUser = newResult.user;
          if (newUser != null) {
            // Update user profile with display name
            await newUser.updateDisplayName(name);

            // Send email verification
            try {
              await newUser.sendEmailVerification();
              print('Verification email sent to: ${newUser.email}');
            } catch (verificationError) {
              print('Failed to send verification email: $verificationError');
            }

            return UserModel(
              name: newUser.displayName ?? name,
              email: newUser.email ?? '',
              uid: newUser.uid,
            );
          }
        } on FirebaseAuthException catch (signInError) {
          // If sign in fails with wrong password, it means the account exists
          // If sign in fails with user-not-found, it means the account was deleted but email is still reserved
          if (signInError.code == 'user-not-found') {
            // This is a special case where the account was deleted but email is still reserved
            // Firebase Auth keeps email addresses reserved for security reasons
            throw FirebaseAuthException(
              code: 'email-reserved-after-deletion',
              message:
                  'This email was previously used and is temporarily reserved. Please use a different email or contact support if you need to reuse this email.',
            );
          } else if (signInError.code == 'wrong-password') {
            // Account exists with a different password
            rethrow;
          } else {
            // Some other sign in error occurred
            rethrow;
          }
        }
      } else {
        // For all other errors, rethrow
        rethrow;
      }
    } catch (e) {
      print('Registration error: $e');
      rethrow;
    }
    return null;
  }

  // Check if user's email is verified
  bool isEmailVerified() {
    final user = _auth.currentUser;
    return user != null && user.emailVerified;
  }

  // Send email verification manually
  Future<void> sendEmailVerification() async {
    final user = _auth.currentUser;
    if (user != null && !user.emailVerified) {
      try {
        await user.sendEmailVerification();
        print('Verification email resent to: ${user.email}');
      } catch (e) {
        print('Failed to resend verification email: $e');
        rethrow;
      }
    }
  }

  // Reload user to check verification status
  Future<void> reloadUser() async {
    final user = _auth.currentUser;
    if (user != null) {
      await user.reload();
    }
  }

  // Clear Google Sign-In cache
  Future<void> clearGoogleSignInCache() async {
    if (!kIsWeb) {
      try {
        await _googleSignIn.disconnect();
        await _googleSignIn.signOut();
      } catch (e) {
        print('Warning: Error clearing Google Sign-In cache: $e');
      }
    }
  }

  // Sign in with Google
  Future<UserModel?> signInWithGoogle() async {
    try {
      // For web platform, we need to handle Google Sign-In differently
      if (kIsWeb) {
        // Use Firebase's built-in Google Sign-In for web
        final GoogleAuthProvider googleProvider = GoogleAuthProvider();
        // Add scopes
        googleProvider.addScope('email');
        googleProvider.addScope('profile');

        final UserCredential userCredential = await _auth.signInWithPopup(
          googleProvider,
        );
        final User? user = userCredential.user;

        if (user != null) {
          return UserModel(
            name: user.displayName ?? 'Google User',
            email: user.email ?? '',
            uid: user.uid,
          );
        }
      } else {
        // For mobile platforms, use the Google Sign-In plugin
        try {
          // Clear cache before signing in to avoid disconnect issues
          await clearGoogleSignInCache();
        } catch (cacheError) {
          print('Warning: Failed to clear Google Sign-In cache: $cacheError');
          // Continue with sign in even if cache clearing fails
        }

        // Trigger the authentication flow
        final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

        if (googleUser == null) {
          // User canceled the sign-in
          return null;
        }

        // Obtain the auth details from the request
        final GoogleSignInAuthentication googleAuth =
            await googleUser.authentication;

        // Create a new credential
        final credential = GoogleAuthProvider.credential(
          accessToken: googleAuth.accessToken,
          idToken: googleAuth.idToken,
        );

        // Once signed in, return the UserCredential
        final UserCredential userCredential = await _auth.signInWithCredential(
          credential,
        );
        final User? user = userCredential.user;

        if (user != null) {
          return UserModel(
            name: user.displayName ?? 'Google User',
            email: user.email ?? '',
            uid: user.uid,
          );
        }
      }
    } on FirebaseAuthException catch (e) {
      print(
        'Firebase Auth error during Google sign in: ${e.code} - ${e.message}',
      );
      rethrow;
    } on PlatformException catch (e) {
      print(
        'Platform exception during Google sign in: ${e.code} - ${e.message}',
      );
      // Handle specific platform exceptions
      if (e.code == 'sign_in_failed') {
        if (e.message?.contains('DEVELOPER_ERROR') == true) {
          print(
            'DEVELOPER_ERROR: Check your SHA-1 fingerprint and Google Sign-In configuration',
          );
        } else if (e.message?.contains('INVALID_ACCOUNT') == true) {
          print('INVALID_ACCOUNT: The account is not valid');
        } else if (e.message?.contains('NETWORK_ERROR') == true) {
          print('NETWORK_ERROR: Check your internet connection');
        } else if (e.message?.contains('failed to disconnect') == true) {
          print(
            'DISCONNECT_ERROR: Failed to disconnect previous Google Sign-In session',
          );
        }
      }
      rethrow;
    } catch (e) {
      print('Unexpected error during Google sign in: $e');
      rethrow;
    }
    return null;
  }

  // Sign out
  Future<void> signOut() async {
    try {
      await _auth.signOut();
      if (!kIsWeb) {
        try {
          await _googleSignIn.signOut();
        } catch (e) {
          print('Warning: Error during Google Sign-Out: $e');
          // Continue even if sign out fails
        }
      }
    } catch (e) {
      print('Error during sign out: $e');
      rethrow;
    }
  }

  // Password reset
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } catch (e) {
      print('Error sending password reset email: $e');
      rethrow;
    }
  }

  // Check if user exists with given email
  Future<bool> doesUserExist(String email) async {
    try {
      // Try to sign in with email and a fake password
      // This will fail but will tell us if the user exists
      await _auth.signInWithEmailAndPassword(
        email: email,
        password: 'tempPassword123!',
      );
      // If we get here, the user exists (shouldn't happen with a fake password)
      return true;
    } on FirebaseAuthException catch (e) {
      // If the error is wrong-password, the user exists
      if (e.code == 'wrong-password') {
        return true;
      }
      // If the error is user-not-found, the user doesn't exist
      if (e.code == 'user-not-found') {
        return false;
      }
      // For any other error, we assume the user exists to be safe
      return true;
    } catch (e) {
      // For any other exception, we assume the user exists to be safe
      return true;
    }
  }

  // Update user email
  Future<void> updateEmail(String newEmail) async {
    try {
      final user = _auth.currentUser;
      if (user != null) {
        await user.updateEmail(newEmail);
        // Send verification email automatically
        await user.sendEmailVerification();
        // Reload user to ensure the update is reflected
        await user.reload();
      } else {
        throw FirebaseAuthException(
          code: 'no-current-user',
          message: 'No current user found',
        );
      }
    } on FirebaseAuthException catch (e) {
      print('Error updating email: ${e.code} - ${e.message}');
      rethrow;
    } catch (e) {
      print('Unexpected error updating email: $e');
      rethrow;
    }
  }

  // Update user display name
  Future<void> updateDisplayName(String newName) async {
    try {
      final user = _auth.currentUser;
      if (user != null) {
        await user.updateDisplayName(newName);
        // Reload user to ensure the update is reflected
        await user.reload();
      } else {
        throw FirebaseAuthException(
          code: 'no-current-user',
          message: 'No current user found',
        );
      }
    } on FirebaseAuthException catch (e) {
      print('Error updating display name: ${e.code} - ${e.message}');
      rethrow;
    } catch (e) {
      print('Unexpected error updating display name: $e');
      rethrow;
    }
  }

  // Upload profile image to Firebase Storage
  Future<String?> uploadProfileImage(String imagePath) async {
    try {
      final user = _auth.currentUser;
      if (user == null) {
        throw FirebaseAuthException(
          code: 'no-current-user',
          message: 'No current user found',
        );
      }

      // For web, we would need a different approach since we can't access the file system directly
      if (kIsWeb) {
        // On web, imagePath would be a data URL or blob
        // This is a simplified implementation
        // In a real app, you would handle the web file upload differently
        print('Web image upload not fully implemented in this example');
        return null;
      }

      // For mobile, upload the file
      final file = File(imagePath);
      final storageRef = FirebaseStorage.instance.ref();
      final profileImagesRef = storageRef.child(
        'profile_images/${user.uid}.jpg',
      );

      final uploadTask = profileImagesRef.putFile(file);
      final snapshot = await uploadTask;
      final downloadUrl = await snapshot.ref.getDownloadURL();

      // Update user profile with the new photo URL
      await user.updatePhotoURL(downloadUrl);
      await user.reload();

      return downloadUrl;
    } on FirebaseException catch (e) {
      print('Error uploading profile image: ${e.code} - ${e.message}');
      rethrow;
    } catch (e) {
      print('Unexpected error uploading profile image: $e');
      rethrow;
    }
  }

  // Change user password
  Future<void> changePassword(
    String currentPassword,
    String newPassword,
  ) async {
    try {
      final user = _auth.currentUser;
      if (user != null && user.email != null) {
        // Re-authenticate user with current password
        final credential = EmailAuthProvider.credential(
          email: user.email!,
          password: currentPassword,
        );
        await user.reauthenticateWithCredential(credential);

        // Update password
        await user.updatePassword(newPassword);

        // Reload user to ensure the update is reflected
        await user.reload();
      } else {
        throw FirebaseAuthException(
          code: 'no-current-user',
          message: 'No current user found or email not available',
        );
      }
    } on FirebaseAuthException catch (e) {
      print('Error changing password: ${e.code} - ${e.message}');
      rethrow;
    } catch (e) {
      print('Unexpected error changing password: $e');
      rethrow;
    }
  }

  // Delete user account
  Future<void> deleteAccount() async {
    try {
      final user = _auth.currentUser;
      if (user != null) {
        await user.delete();
      } else {
        throw FirebaseAuthException(
          code: 'no-current-user',
          message: 'No current user found',
        );
      }
    } on FirebaseAuthException catch (e) {
      print('Error deleting account: ${e.code} - ${e.message}');
      rethrow;
    } catch (e) {
      print('Unexpected error deleting account: $e');
      rethrow;
    }
  }
}
