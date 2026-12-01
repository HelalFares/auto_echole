import 'dart:async';
import 'dart:io' show Platform;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthRepo {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  User? get currentUser => _auth.currentUser;

  // --- Remember Me ---
  Future<void> saveRememberMe(bool remember, String email) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('remember_me', remember);
    if (remember) {
      await prefs.setString('saved_email', email.trim());
    } else {
      await prefs.remove('saved_email');
    }
  }

  Future<dynamic> getSavedCredentials() async {
    final prefs = await SharedPreferences.getInstance();
    return {
      'remember': prefs.getBool('remember_me') ?? true,
      'email': prefs.getString('saved_email') ?? '',
    };
  }

  Future<void> checkSessionOnStart() async {
    final prefs = await SharedPreferences.getInstance();
    final remember = prefs.getBool('remember_me') ?? true;
    if (!remember && _auth.currentUser != null) {
      await _auth.signOut();
    }
  }

  // --- 1. Email & Password ---
  Future<void> signIn(String email, String password, bool rememberMe) async {
    await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
    await saveRememberMe(rememberMe, email);
  }

  // --- Mot de passe oublié ---
  Future<void> sendPasswordReset(String email) async {
    await _auth.sendPasswordResetEmail(email: email.trim());
  }

  // --- 2. Google Sign-In (Android & Web) ---
  Future<void> signInWithGoogle() async {
    if (!kIsWeb && Platform.isWindows) {
      throw Exception('Google Sign-In disponible sur Android/Web. Utilisez Email ou Téléphone sur Windows.');
    }
    await GoogleSignIn.instance.initialize();
    final googleUser = await GoogleSignIn.instance.authenticate();
    final googleAuth = googleUser.authentication;
    final credential = GoogleAuthProvider.credential(
      idToken: googleAuth.idToken,
    );
    await _auth.signInWithCredential(credential);
  }

  // --- 3. Téléphone (SMS OTP) ---
  Future<void> verifyPhoneNumber({
    required String phoneNumber,
    required Function(String verificationId) onCodeSent,
    required Function(String error) onError,
  }) async {
    await _auth.verifyPhoneNumber(
      phoneNumber: phoneNumber.trim(),
      verificationCompleted: (PhoneAuthCredential credential) async {
        await _auth.signInWithCredential(credential);
      },
      verificationFailed: (FirebaseAuthException e) {
        onError(e.message ?? 'Erreur SMS');
      },
      codeSent: (String verificationId, int? resendToken) {
        onCodeSent(verificationId);
      },
      codeAutoRetrievalTimeout: (_) {},
    );
  }

  Future<void> confirmSmsCode(String verificationId, String smsCode) async {
    final credential = PhoneAuthProvider.credential(
      verificationId: verificationId,
      smsCode: smsCode.trim(),
    );
    await _auth.signInWithCredential(credential);
  }

  Future<void> signOut() async {
    if (!kIsWeb && !Platform.isWindows) {
      await GoogleSignIn.instance.signOut();
    }
    await _auth.signOut();
  }
  //sign with email
  Future<void> signUp(String fullName, String email, String password) async {
  final cred = await _auth.createUserWithEmailAndPassword(
    email: email.trim(),
    password: password,
  );
  await cred.user?.updateDisplayName(fullName.trim());
  await saveRememberMe(true, email);
}
}