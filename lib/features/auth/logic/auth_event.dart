import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class AuthCheckRequested extends AuthEvent {}

class AuthLoginRequested extends AuthEvent {
  final String email;
  final String password;
  final bool rememberMe;
  AuthLoginRequested(this.email, this.password, this.rememberMe);
  @override
  List<Object?> get props => [email, password, rememberMe];
}

class AuthGoogleLoginRequested extends AuthEvent {}

class AuthPhoneSendCodeRequested extends AuthEvent {
  final String phoneNumber;
  AuthPhoneSendCodeRequested(this.phoneNumber);
  @override
  List<Object?> get props => [phoneNumber];
}

class AuthPhoneVerifyCodeRequested extends AuthEvent {
  final String verificationId;
  final String smsCode;
  AuthPhoneVerifyCodeRequested(this.verificationId, this.smsCode);
  @override
  List<Object?> get props => [verificationId, smsCode];
}

class AuthResetPasswordRequested extends AuthEvent {
  final String email;
  AuthResetPasswordRequested(this.email);
  @override
  List<Object?> get props => [email];
}

class AuthSignUpRequested extends AuthEvent {
  final String fullName;
  final String email;
  final String password;
  AuthSignUpRequested(this.fullName, this.email, this.password);
  @override
  List<Object?> get props => [fullName, email, password];
}
class AuthLogoutRequested extends AuthEvent {}