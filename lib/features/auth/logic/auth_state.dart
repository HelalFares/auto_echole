import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract class AuthState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}
class AuthLoading extends AuthState {}

class Authenticated extends AuthState {
  final User user;
  Authenticated(this.user);
  @override
  List<Object?> get props => [user.uid];
}

class Unauthenticated extends AuthState {}

class AuthSmsCodeSent extends AuthState {
  final String verificationId;
  AuthSmsCodeSent(this.verificationId);
  @override
  List<Object?> get props => [verificationId];
}

class AuthResetEmailSent extends AuthState {}

class AuthFailure extends AuthState {
  final String message;
  AuthFailure(this.message);
  @override
  List<Object?> get props => [message];
}