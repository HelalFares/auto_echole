import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../data/auth_repo.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepo _repo;

  AuthBloc(this._repo) : super(AuthInitial()) {
    on<AuthCheckRequested>((event, emit) async {
      await _repo.checkSessionOnStart();
      final user = _repo.currentUser;
      emit(user != null ? Authenticated(user) : Unauthenticated());
    });

    on<AuthLoginRequested>((event, emit) async {
      emit(AuthLoading());
      try {
        await _repo.signIn(event.email, event.password, event.rememberMe);
        final user = _repo.currentUser;
        if (user != null) emit(Authenticated(user));
      } on FirebaseAuthException catch (e) {
        emit(AuthFailure(_mapFirebaseError(e.code)));
      } catch (e) {
        emit(AuthFailure(_cleanError(e)));
      }
    });

    on<AuthGoogleLoginRequested>((event, emit) async {
      emit(AuthLoading());
      try {
        await _repo.signInWithGoogle();
        final user = _repo.currentUser;
        if (user != null) emit(Authenticated(user));
      } on FirebaseAuthException catch (e) {
        emit(AuthFailure(_mapFirebaseError(e.code)));
      } catch (e) {
        emit(AuthFailure(_cleanError(e)));
      }
    });

    on<AuthPhoneSendCodeRequested>((event, emit) async {
      emit(AuthLoading());
      final completer = Completer<void>();
      await _repo.verifyPhoneNumber(
        phoneNumber: event.phoneNumber,
        onCodeSent: (verId) {
          emit(AuthSmsCodeSent(verId));
          if (!completer.isCompleted) completer.complete();
        },
        onError: (err) {
          emit(AuthFailure(err));
          if (!completer.isCompleted) completer.complete();
        },
      );
      await completer.future;
    });

    on<AuthPhoneVerifyCodeRequested>((event, emit) async {
      emit(AuthLoading());
      try {
        await _repo.confirmSmsCode(event.verificationId, event.smsCode);
        final user = _repo.currentUser;
        if (user != null) emit(Authenticated(user));
      } on FirebaseAuthException catch (e) {
        emit(AuthFailure(_mapFirebaseError(e.code)));
      } catch (e) {
        emit(AuthFailure(_cleanError(e)));
      }
    });

    on<AuthResetPasswordRequested>((event, emit) async {
      emit(AuthLoading());
      try {
        await _repo.sendPasswordReset(event.email);
        emit(AuthResetEmailSent());
      } on FirebaseAuthException catch (e) {
        emit(AuthFailure(_mapFirebaseError(e.code)));
      } catch (e) {
        emit(AuthFailure(_cleanError(e)));
      }
    });

    on<AuthLogoutRequested>((event, emit) async {
      await _repo.signOut();
      emit(Unauthenticated());
    });
  }

  String _mapFirebaseError(String code) {
    switch (code) {
      case 'invalid-credential':
      case 'wrong-password':
      case 'user-not-found':
        return 'Email ou mot de passe incorrect.';
      case 'invalid-email':
        return 'Format d’adresse email invalide.';
      case 'user-disabled':
        return 'Ce compte a été désactivé.';
      case 'too-many-requests':
        return 'Trop de tentatives. Réessayez dans quelques minutes.';
      case 'network-request-failed':
        return 'Pas de connexion Internet. Vérifiez votre réseau.';
      case 'invalid-verification-code':
        return 'Code SMS incorrect.';
      case 'invalid-phone-number':
        return 'Numéro de téléphone invalide (ex: +213555000000).';
      default:
        return 'Une erreur est survenue ($code).';
    }
  }

  String _cleanError(Object e) {
    return e.toString().replaceFirst('Exception: ', '');
  }
  
  on<AuthSignUpRequested>((event, emit) async {
  emit(AuthLoading());
  try {
    await _repo.signUp(event.fullName, event.email, event.password);
    final user = _repo.currentUser;
    if (user != null) emit(Authenticated(user));
  } on FirebaseAuthException catch (e) {
    emit(AuthFailure(_mapFirebaseError(e.code)));
  } catch (e) {
    emit(AuthFailure(_cleanError(e)));
  }
});
}