import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/localization/l10n/app_localizations.dart';
import '../data/auth_repo.dart';
import '../logic/auth_bloc.dart';
import '../logic/auth_event.dart';
import '../logic/auth_state.dart';
import 'forgot_password_screen.dart';
import '../../../core/widgets/brand_logo.dart';
import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _obscure = true;
  bool _rememberMe = true;

  @override
  void initState() {
    super.initState();
    _loadSavedPrefs();
  }

  Future<void> _loadSavedPrefs() async {
    final data = await AuthRepo().getSavedCredentials();
    if (!mounted) return;
    setState(() {
      _rememberMe = data['remember'] as bool;
      _emailCtrl.text = data['email'] as String;
    });
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  void _showErrorDialog(String message, AppLocalizations l10n) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        icon: const Icon(Icons.error_outline, color: Colors.red, size: 44),
        title: Text(l10n.errorTitle),
        content: Text(message, textAlign: TextAlign.center),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.okButton),
          ),
        ],
      ),
    );
  }

  void _showPhoneAuthDialog(AppLocalizations l10n) {
    final phoneCtrl = TextEditingController(text: '+213');
    final codeCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (dialogCtx) => BlocProvider.value(
        value: context.read<AuthBloc>(),
        child: BlocBuilder<AuthBloc, AuthState>(
          builder: (ctx, state) {
            final isCodeSent = state is AuthSmsCodeSent;
            return AlertDialog(
              title: Text(l10n.phoneSignIn),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (!isCodeSent)
                    TextField(
                      controller: phoneCtrl,
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        labelText: l10n.phoneNumberLabel,
                        prefixIcon: const Icon(Icons.phone),
                        border: const OutlineInputBorder(),
                      ),
                    )
                  else
                    TextField(
                      controller: codeCtrl,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: l10n.enterSmsCode,
                        prefixIcon: const Icon(Icons.sms),
                        border: const OutlineInputBorder(),
                      ),
                    ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogCtx),
                  child: const Text('Annuler'),
                ),
                FilledButton(
                  onPressed: state is AuthLoading
                      ? null
                      : () {
                          if (!isCodeSent) {
                            ctx.read<AuthBloc>().add(AuthPhoneSendCodeRequested(phoneCtrl.text));
                          } else {
                            ctx.read<AuthBloc>().add(
                                  AuthPhoneVerifyCodeRequested(state.verificationId, codeCtrl.text),
                                );
                            Navigator.pop(dialogCtx);
                          }
                        },
                  child: Text(isCodeSent ? l10n.verifyCode : l10n.sendCode),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Card(
              margin: const EdgeInsets.all(24),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: BlocConsumer<AuthBloc, AuthState>(
                  listener: (context, state) {
                    if (state is AuthFailure) {
                      _showErrorDialog(state.message, l10n);
                    }
                  },
                  builder: (context, state) {
                    final loading = state is AuthLoading;
                    return Form(
                      key: _formKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.directions_car_filled, size: 56),
                          const SizedBox(height: 12),
                          Text(l10n.loginTitle, style: Theme.of(context).textTheme.headlineSmall),
                          const SizedBox(height: 24),
                          TextFormField(
                            controller: _emailCtrl,
                            keyboardType: TextInputType.emailAddress,
                            decoration: InputDecoration(
                              labelText: l10n.emailLabel,
                              prefixIcon: const Icon(Icons.email_outlined),
                              border: const OutlineInputBorder(),
                            ),
                            validator: (v) => (v == null || !v.contains('@')) ? l10n.emailLabel : null,
                          ),
                          const SizedBox(height: 16),
                          TextFormField(
                            controller: _passCtrl,
                            obscureText: _obscure,
                            decoration: InputDecoration(
                              labelText: l10n.passwordLabel,
                              prefixIcon: const Icon(Icons.lock_outline),
                              border: const OutlineInputBorder(),
                              suffixIcon: IconButton(
                                icon: Icon(_obscure ? Icons.visibility : Icons.visibility_off),
                                onPressed: () => setState(() => _obscure = !_obscure),
                              ),
                            ),
                            validator: (v) => (v == null || v.length < 6) ? l10n.passwordLabel : null,
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Checkbox(
                                    value: _rememberMe,
                                    onChanged: (val) => setState(() => _rememberMe = val ?? true),
                                  ),
                                  Text(l10n.rememberMe),
                                ],
                              ),
                              TextButton(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => ForgotPasswordScreen(initialEmail: _emailCtrl.text),
                                    ),
                                  );
                                },
                                child: Text(l10n.forgotPassword),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            height: 48,
                            child: FilledButton(
                              onPressed: loading
                                  ? null
                                  : () {
                                      if (_formKey.currentState!.validate()) {
                                        context.read<AuthBloc>().add(
                                              AuthLoginRequested(_emailCtrl.text, _passCtrl.text, _rememberMe),
                                            );
                                      }
                                    },
                              child: loading
                                  ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2))
                                  : Text(l10n.loginButton),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              const Expanded(child: Divider()),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 12),
                                child: Text(l10n.orContinueWith, style: Theme.of(context).textTheme.bodySmall),
                              ),
                              const Expanded(child: Divider()),
                            ],
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton.icon(
                                  onPressed: loading
                                      ? null
                                      : () => context.read<AuthBloc>().add(AuthGoogleLoginRequested()),
                                  icon: const Icon(Icons.g_mobiledata, size: 28),
                                  label: const Text('Google'),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: OutlinedButton.icon(
                                  onPressed: loading ? null : () => _showPhoneAuthDialog(l10n),
                                  icon: const Icon(Icons.phone_android),
                                  label: Text(l10n.phoneSignIn),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}