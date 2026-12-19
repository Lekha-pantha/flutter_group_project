import 'package:basket/navigation/main_navigation.dart';
import 'package:flutter/material.dart';

import '../../core/app_colors.dart';
import '../../core/validators.dart';
import '../../widgets/auth_layout.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/primary_button.dart';
import '../../widgets/social_button.dart';
import 'forgot_password_page.dart';
import 'register_page.dart';
// import '../home/home_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _remember = false;
  bool _loading = false;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  // Future<void> _login() async {
  //   FocusScope.of(context).unfocus();
  //   if (!_formKey.currentState!.validate()) return;

  //   setState(() => _loading = true);

  //   // TODO: call your login API here.
  //   // If _remember is true, store the token (flutter_secure_storage).
  //   await Future.delayed(const Duration(seconds: 1));

  //   if (!mounted) return;
  //   setState(() => _loading = false);
  //   ScaffoldMessenger.of(context)
  //       .showSnackBar(const SnackBar(content: Text('Login successful (demo)')));
  // }

  //replace above code by pradip to redirect to home page after login

  Future<void> _login() async {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) return;

    setState(() => _loading = true);

    // Simulate login for demo purposes
    await Future.delayed(const Duration(seconds: 1));

    if (!mounted) return;

  // Navigate to Home Screen
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (context) => const MainNavigation()),
  );
}

    setState(() => _loading = false);

    // Navigate to Home Screen
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const HomePage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      title: 'Welcome back',
      subtitle: 'Sign in to continue shopping your favourite styles.',
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            CustomTextField(
              label: 'Email address',
              hint: 'you@example.com',
              icon: Icons.mail_outline_rounded,
              controller: _emailCtrl,
              keyboardType: TextInputType.emailAddress,
              validator: Validators.email,
            ),
            const SizedBox(height: 18),
            CustomTextField(
              label: 'Password',
              hint: 'Enter your password',
              icon: Icons.lock_outline_rounded,
              controller: _passCtrl,
              isPassword: true,
              textInputAction: TextInputAction.done,
              validator: (v) => Validators.required(v, 'Password'),
              onSubmitted: (_) => _login(),
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: () => setState(() => _remember = !_remember),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(
                      children: [
                        SizedBox(
                          height: 22,
                          width: 22,
                          child: Checkbox(
                            value: _remember,
                            onChanged: (v) =>
                                setState(() => _remember = v ?? false),
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Remember me',
                          style: TextStyle(fontSize: 13.5),
                        ),
                      ],
                    ),
                  ),
                ),
                TextButton(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ForgotPasswordPage(),
                    ),
                  ),
                  child: const Text(
                    'Forgot password?',
                    style: TextStyle(
                      color: AppColors.gold,
                      fontWeight: FontWeight.w700,
                      fontSize: 13.5,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            PrimaryButton(
              text: 'Sign in',
              loading: _loading,
              onPressed: _login,
            ),
            const SizedBox(height: 26),
            Row(
              children: const [
                Expanded(child: Divider(color: AppColors.border)),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 14),
                  child: Text(
                    'or continue with',
                    style: TextStyle(
                      fontSize: 12.5,
                      color: AppColors.textMuted,
                    ),
                  ),
                ),
                Expanded(child: Divider(color: AppColors.border)),
              ],
            ),
            const SizedBox(height: 22),
            SocialButton(
              label: 'Continue with Google',
              icon: Icons.g_mobiledata_rounded,
              onPressed: () {
                // TODO: Google sign-in
              },
            ),
            const SizedBox(height: 28),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Don't have an account?",
                  style: TextStyle(color: AppColors.textMuted),
                ),
                TextButton(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const RegisterPage()),
                  ),
                  child: const Text(
                    'Create account',
                    style: TextStyle(
                      color: AppColors.ink,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
