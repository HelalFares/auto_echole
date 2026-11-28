import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/localization/l10n/app_localizations.dart';
import '../logic/auth_bloc.dart';
import '../logic/auth_event.dart';
import '../logic/auth_state.dart';

class ForgotPasswordScreen extends StatefulWidget {
  final String initialEmail;
  const ForgotPasswordScreen({super.key, this.initialEmail = ''});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _emailCtrl;

  @override
  void initState() {
    super.initState();
    _emailCtrl = TextEditingController(text: widget.initialEmail);
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.resetPasswordTitle)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Card(
            margin: const EdgeInsets.all(24),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: BlocConsumer<AuthBloc, AuthState>(
                listener: (context, state) {
                  if (state is AuthResetEmailSent) {
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        icon: const Icon(Icons.mark_email_read, color: Colors.green, size: 42),
                        title: Text(l10n.resetPasswordTitle),
                        content: Text(l10n.resetLinkSent),
                        actions: [
                          FilledButton(
                            onPressed: () {
                              Navigator.pop(context); // fermer dialog
                              Navigator.pop(context); // retour au login
                            },
                            child: Text(l10n.okButton),
                          ),
                        ],
                      ),
                    );
                  } else if (state is AuthFailure) {
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        icon: const Icon(Icons.error_outline, color: Colors.red, size: 42),
                        title: Text(l10n.errorTitle),
                        content: Text(state.message),
                        actions: [
                          FilledButton(onPressed: () => Navigator.pop(context), child: Text(l10n.okButton)),
                        ],
                      ),
                    );
                  }
                },
                builder: (context, state) {
                  final loading = state is AuthLoading;
                  return Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.lock_reset, size: 56),
                        const SizedBox(height: 12),
                        Text(l10n.resetPasswordDesc, textAlign: TextAlign.center),
                        const SizedBox(height: 20),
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
                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          height: 48,
                          child: FilledButton(
                            onPressed: loading
                                ? null
                                : () {
                                    if (_formKey.currentState!.validate()) {
                                      context.read<AuthBloc>().add(AuthResetPasswordRequested(_emailCtrl.text));
                                    }
                                  },
                            child: loading
                                ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2))
                                : Text(l10n.sendResetLink),
                          ),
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
    );
  }
}