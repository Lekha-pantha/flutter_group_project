import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../core/validators.dart';
import '../../widgets/auth_layout.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/primary_button.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  bool _loading = false;
  bool _sent = false;

  @override
  void dispose() {
    _emailCtrl.dispose();
    super.dispose();
  }

  Future<void> _sendLink() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    setState(() => _loading = true);

    // TODO: call your "send reset link / OTP" API here.
    await Future.delayed(const Duration(seconds: 1));

    if (!mounted) return;
    setState(() {
      _loading = false;
      _sent = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      showBack: true,
      title: _sent ? 'Check your email' : 'Forgot password?',
      subtitle: _sent
          ? 'We sent a password reset link to ${_emailCtrl.text.trim()}.'
          : "No worries. Enter your email and we'll send you a reset link.",
      child: _sent ? _buildSuccess(context) : _buildForm(),
    );
  }

  Widget _buildForm() {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          CustomTextField(
            label: 'Email address',
            hint: 'you@example.com',
            icon: Icons.mail_outline_rounded,
            controller: _emailCtrl,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.done,
            validator: Validators.email,
            onSubmitted: (_) => _sendLink(),
          ),
          const SizedBox(height: 24),
          PrimaryButton(
            text: 'Send reset link',
            loading: _loading,
            onPressed: _sendLink,
          ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Back to sign in',
              style:
                  TextStyle(color: AppColors.ink, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuccess(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
          ),
          child: const Column(
            children: [
              Icon(Icons.mark_email_read_outlined,
                  size: 44, color: AppColors.gold),
              SizedBox(height: 12),
              Text(
                "Didn't get it? Check your spam folder or try again in a minute.",
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: 13.5, height: 1.4, color: AppColors.textMuted),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        PrimaryButton(
          text: 'Back to sign in',
          onPressed: () => Navigator.pop(context),
        ),
        const SizedBox(height: 8),
        TextButton(
          onPressed: () => setState(() => _sent = false),
          child: const Text(
            'Use a different email',
            style: TextStyle(color: AppColors.ink, fontWeight: FontWeight.w700),
          ),
        ),
      ],
    );
  }
}