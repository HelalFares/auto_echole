// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Driving School Pro';

  @override
  String get navDashboard => 'Home';

  @override
  String get navCandidats => 'Candidates';

  @override
  String get navPlanning => 'Schedule';

  @override
  String get navExamens => 'Exams';

  @override
  String get navSettings => 'Settings';

  @override
  String get themeMode => 'Theme';

  @override
  String get lightMode => 'Light';

  @override
  String get darkMode => 'Dark';

  @override
  String get language => 'Language';

  @override
  String get loginTitle => 'Driving School Login';

  @override
  String get emailLabel => 'Email Address';

  @override
  String get passwordLabel => 'Password';

  @override
  String get loginButton => 'Sign In';

  @override
  String get logoutButton => 'Sign Out';

  @override
  String get authError => 'Invalid email or password';

  @override
  String get rememberMe => 'Remember me';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get resetPasswordTitle => 'Reset Password';

  @override
  String get resetPasswordDesc =>
      'Enter your email to receive a password reset link.';

  @override
  String get sendResetLink => 'Send Reset Link';

  @override
  String get resetLinkSent => 'A password reset email has been sent!';

  @override
  String get orContinueWith => 'Or continue with';

  @override
  String get googleSignIn => 'Continue with Google';

  @override
  String get phoneSignIn => 'Phone (SMS)';

  @override
  String get phoneNumberLabel => 'Phone Number (+213...)';

  @override
  String get sendCode => 'Send Code';

  @override
  String get enterSmsCode => 'Enter 6-digit SMS code';

  @override
  String get verifyCode => 'Verify';

  @override
  String get errorTitle => 'Login Error';

  @override
  String get okButton => 'OK';
}
