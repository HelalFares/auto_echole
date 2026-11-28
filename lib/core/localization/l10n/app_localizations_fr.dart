// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'Auto-École Pro';

  @override
  String get navDashboard => 'Accueil';

  @override
  String get navCandidats => 'Candidats';

  @override
  String get navPlanning => 'Planning';

  @override
  String get navExamens => 'Examens';

  @override
  String get navSettings => 'Réglages';

  @override
  String get themeMode => 'Thème';

  @override
  String get lightMode => 'Clair';

  @override
  String get darkMode => 'Sombre';

  @override
  String get language => 'Langue';

  @override
  String get loginTitle => 'Connexion Auto-École';

  @override
  String get emailLabel => 'Adresse Email';

  @override
  String get passwordLabel => 'Mot de passe';

  @override
  String get loginButton => 'Se connecter';

  @override
  String get logoutButton => 'Déconnexion';

  @override
  String get authError => 'Email ou mot de passe incorrect';

  @override
  String get rememberMe => 'Se souvenir de moi';

  @override
  String get forgotPassword => 'Mot de passe oublié ?';

  @override
  String get resetPasswordTitle => 'Réinitialiser le mot de passe';

  @override
  String get resetPasswordDesc =>
      'Entrez votre email pour recevoir un lien de réinitialisation.';

  @override
  String get sendResetLink => 'Envoyer le lien';

  @override
  String get resetLinkSent => 'Un email de réinitialisation a été envoyé !';

  @override
  String get orContinueWith => 'Ou continuer avec';

  @override
  String get googleSignIn => 'Continuer avec Google';

  @override
  String get phoneSignIn => 'Téléphone (SMS)';

  @override
  String get phoneNumberLabel => 'Numéro de téléphone (+213...)';

  @override
  String get sendCode => 'Envoyer le code';

  @override
  String get enterSmsCode => 'Entrez le code SMS à 6 chiffres';

  @override
  String get verifyCode => 'Vérifier';

  @override
  String get errorTitle => 'Erreur de connexion';

  @override
  String get okButton => 'Compris';
}
