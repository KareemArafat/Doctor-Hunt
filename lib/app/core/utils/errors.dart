import 'dart:async';
import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class UserMessageException implements Exception {
  const UserMessageException(this.message);
  final String message;

  @override
  String toString() => message;
}

class Errors {
  final String errorMessage;

  const Errors({required this.errorMessage});

  factory Errors.fromException(Object error) {
    debugPrint('Caught Error (${error.runtimeType}): $error');

    if (error is FirebaseAuthException) {
      return Errors.fromFirebaseAuth(error);
    }
    if (error is GoogleSignInException) {
      return Errors.fromGoogleSignIn(error);
    }
    if (error is FirebaseException) {
      return Errors.fromFirebase(error);
    }
    if (error is SocketException) {
      return const Errors(
        errorMessage: 'No internet connection. Please check your network.',
      );
    }
    if (error is TimeoutException) {
      return const Errors(
        errorMessage: 'Connection timed out. Please try again.',
      );
    }
    if (error is PlatformException) {
      return Errors.fromPlatform(error);
    }
    if (error is FormatException) {
      return const Errors(errorMessage: 'Invalid data format received.');
    }
    if (error is UserMessageException) {
      return Errors(errorMessage: error.message);
    }

    return const Errors(
      errorMessage: 'Something went wrong. Please try again.',
    );
  }

  factory Errors.fromGoogleSignIn(GoogleSignInException e) {
    final message = switch (e.code) {
      GoogleSignInExceptionCode.canceled =>
        'Google sign-in was cancelled or the account needs to sign in again.',
      GoogleSignInExceptionCode.interrupted =>
        'Google sign-in was interrupted. Please try again.',
      GoogleSignInExceptionCode.clientConfigurationError =>
        'Google sign-in is not configured correctly for this build.',
      GoogleSignInExceptionCode.providerConfigurationError =>
        'Google sign-in provider is not configured correctly.',
      GoogleSignInExceptionCode.uiUnavailable =>
        'Google sign-in is not available on this device right now.',
      GoogleSignInExceptionCode.userMismatch =>
        'This Google account does not match the signed in user.',
      _ => e.description ?? 'Google sign-in failed. Please try again.',
    };
    return Errors(errorMessage: message);
  }

  factory Errors.fromFirebaseAuth(FirebaseAuthException e) {
    final message = switch (e.code) {
      // Email & Password
      'invalid-email' => 'The email address is invalid.',
      'user-disabled' => 'This user account has been disabled.',
      'user-not-found' => 'No account found with this email.',
      'wrong-password' => 'Incorrect password. Please try again.',
      'invalid-credential' => 'Invalid email or password.',
      'email-already-in-use' => 'An account already exists with this email.',
      'weak-password' => 'Password is too weak. Use at least 6 characters.',
      'operation-not-allowed' => 'This sign-in method is not enabled.',

      // Re-authentication & Providers (Google, Apple, etc.)
      'requires-recent-login' =>
        'Please log in again before updating sensitive settings.',
      'account-exists-with-different-credential' =>
        'An account already exists with a different sign-in method.',
      'credential-already-in-use' =>
        'This credential is already linked to another user account.',
      'provider-already-linked' =>
        'This sign-in method is already linked to your account.',
      'user-mismatch' =>
        'The provided credentials do not match the current user.',
      'popup-closed-by-user' ||
      'cancelled-popup-request' => 'Sign-in was cancelled.',

      // Phone Auth / OTP
      'invalid-phone-number' => 'The phone number format is invalid.',
      'invalid-verification-code' =>
        'Invalid verification code. Please check and try again.',
      'invalid-verification-id' =>
        'Verification session invalid. Please request a new code.',
      'session-expired' =>
        'Verification code expired. Please request a new one.',
      'quota-exceeded' =>
        'SMS quota exceeded for today. Please try again later.',

      // Tokens & Action Links (Reset Password / Verify Email)
      'user-token-expired' ||
      'invalid-user-token' => 'Your session has expired. Please sign in again.',
      'expired-action-code' =>
        'This link has expired. Please request a new one.',
      'invalid-action-code' => 'This link is invalid or has already been used.',

      // Network & Rate Limiting
      'too-many-requests' => 'Too many attempts. Please try again later.',
      'network-request-failed' => 'Network error. Check your connection.',
      'internal-error' => 'Internal server error. Please try again later.',

      _ => e.message ?? 'Authentication failed. Please try again.',
    };
    return Errors(errorMessage: message);
  }

  factory Errors.fromFirebase(FirebaseException e) {
    // توحيد الكود في حال أرجع Firebase Storage بادئة 'storage/'
    final normalizedCode = e.code.replaceFirst('storage/', '');

    final message = switch (normalizedCode) {
      // Firestore & General Firebase Codes
      'permission-denied' ||
      'unauthorized' => 'You do not have permission to perform this action.',
      'not-found' ||
      'object-not-found' => 'The requested file or record was not found.',
      'already-exists' => 'This record already exists.',
      'unavailable' => 'Service is currently unavailable. Please try again.',
      'deadline-exceeded' ||
      'retry-limit-exceeded' => 'The request timed out. Please try again.',
      'unauthenticated' => 'Please sign in to continue.',
      'cancelled' || 'canceled' => 'The operation was cancelled.',
      'resource-exhausted' ||
      'quota-exceeded' => 'Service quota exceeded. Please try again later.',
      'failed-precondition' =>
        'Operation cannot be completed in the current state.',
      'aborted' => 'The operation was aborted due to a conflict. Please retry.',
      'invalid-argument' => 'Invalid data provided. Please check your inputs.',
      'out-of-range' => 'The provided value is out of the allowed range.',
      'unimplemented' => 'This feature is currently not supported.',
      'internal' ||
      'unknown' => 'An internal server error occurred. Please try again.',
      'data-loss' => 'Unrecoverable data error occurred.',
      'network-request-failed' => 'Network error. Check your connection.',

      // Extra Firebase Storage Codes
      'invalid-checksum' =>
        'File upload corrupted. Please try uploading again.',
      'project-not-found' || 'bucket-not-found' =>
        'Storage configuration error. Please contact support.',

      _ => e.message ?? 'A service error occurred. Please try again.',
    };
    return Errors(errorMessage: message);
  }

  factory Errors.fromPlatform(PlatformException e) {
    final message = switch (e.code) {
      'sign_in_canceled' || 'sign_in_cancelled' => 'Sign-in was cancelled.',
      'network_error' => 'Network error. Please check your connection.',
      'sign_in_failed' => 'Sign-in failed. Please try again.',
      _ => e.message ?? 'A device error occurred.',
    };
    return Errors(errorMessage: message);
  }
}
