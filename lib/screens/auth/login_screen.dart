import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app.dart';
import '../../core/theme/app_text.dart';
import '../../core/utils/validators.dart';
import '../../core/widgets/ember_button.dart';
import '../../core/widgets/ember_snack.dart';
import '../../core/widgets/ember_text_field.dart';
import '../../core/widgets/google_sign_button.dart';
import '../../providers/auth_provider.dart';
import '../../services/auth_service.dart';
import 'auth_scaffold.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  bool _loading = false;
  bool _googleLoading = false;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _goHome() {
    Navigator.of(context)
        .pushNamedAndRemoveUntil(AppRoutes.home, (route) => false);
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      await context.read<AuthProvider>().signIn(_email.text, _password.text);
      if (mounted) _goHome();
    } on AuthFailure catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _google() async {
    setState(() {
      _googleLoading = true;
      _error = null;
    });
    try {
      await context.read<AuthProvider>().signInWithGoogle();
      if (mounted) _goHome();
    } on AuthFailure catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _googleLoading = false);
    }
  }

  Future<void> _forgotPassword() async {
    final email = _email.text.trim();
    if (Validators.email(email) != null) {
      showEmberSnack(context, 'Enter your email first');
      return;
    }
    try {
      await context.read<AuthProvider>().sendPasswordReset(email);
      if (mounted) showEmberSnack(context, 'Password reset email sent');
    } on AuthFailure catch (e) {
      if (mounted) setState(() => _error = e.message);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDemo = context.read<AuthProvider>().isDemo;
    return AuthScaffold(
      title: 'SIGN IN',
      showBack: Navigator.of(context).canPop(),
      banner: isDemo ? const DemoModeBanner() : null,
      footerLabel: 'NO ACCOUNT YET',
      footerAction: 'SIGN UP',
      onFooterTap: () => Navigator.of(context).pushNamed(AppRoutes.signUp),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            EmberTextField(
              label: 'Email',
              hint: 'elena.vance@emberroast.co',
              controller: _email,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.email],
              validator: Validators.email,
            ),
            const SizedBox(height: 24),
            EmberTextField(
              label: 'Password',
              hint: '••••••••••••',
              controller: _password,
              obscure: true,
              textInputAction: TextInputAction.done,
              autofillHints: const [AutofillHints.password],
              validator: Validators.password,
              onSubmitted: (_) => _submit(),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: _forgotPassword,
                child: Padding(
                  padding: const EdgeInsets.only(top: 12, bottom: 4),
                  child: Text('FORGOT PASSWORD', style: AppText.labelSm),
                ),
              ),
            ),
            if (_error != null) ...[
              const SizedBox(height: 8),
              FormError(_error!),
            ],
            const SizedBox(height: 24),
            EmberButton(
              label: 'CONTINUE',
              loading: _loading,
              onPressed: _googleLoading ? null : _submit,
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                const Expanded(child: Divider(height: 1)),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text('OR', style: AppText.labelSm),
                ),
                const Expanded(child: Divider(height: 1)),
              ],
            ),
            const SizedBox(height: 24),
            GoogleSignButton(
              loading: _googleLoading,
              onPressed: _loading ? null : _google,
            ),
          ],
        ),
      ),
    );
  }
}
