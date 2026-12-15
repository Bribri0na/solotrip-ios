import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../main.dart';
import '../theme/app_theme.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool loading = false;
  String? error;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> submit({required bool isSignUp}) async {
    setState(() {
      loading = true;
      error = null;
    });
    try {
      final email = emailController.text.trim();
      final password = passwordController.text;
      if (isSignUp) {
        await supabase.auth.signUp(email: email, password: password);
      } else {
        await supabase.auth.signInWithPassword(
          email: email,
          password: password,
        );
      }
    } on AuthException catch (e) {
      setState(() => error = e.message);
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  Future<void> signInWithGoogle() async {
    setState(() {
      loading = true;
      error = null;
    });
    try {
      await supabase.auth.signInWithOAuth(
        OAuthProvider.google,
        redirectTo: kIsWeb ? null : 'hippocamp://login-callback',
        authScreenLaunchMode: LaunchMode.externalApplication,
      );
    } on AuthException catch (e) {
      setState(() => error = e.message);
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset('assets/brand/logo.png', height: 96),
              const SizedBox(height: AppSpacing.md),
              const Text(
                'Hippocamp',
                textAlign: TextAlign.center,
                style: AppText.pageTitle,
              ),

              const SizedBox(height: AppSpacing.xs),
              const Text(
                'Find a buddy for a moment',
                textAlign: TextAlign.center,
                style: AppText.bodySmall,
              ),
              const SizedBox(height: AppSpacing.xxl),

              OutlinedButton.icon(
                onPressed: loading ? null : signInWithGoogle,
                icon: Image.asset(
                  'assets/icons/google_g.png',
                  width: 20,
                  height: 20,
                ),
                label: const Text('Continue with Google'),
              ),
              const SizedBox(height: AppSpacing.lg),
              const Row(
                children: [
                  Expanded(child: Divider()),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: AppSpacing.sm),
                    child: Text('or', style: AppText.bodySmall),
                  ),
                  Expanded(child: Divider()),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),

              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                autocorrect: false,
                decoration: const InputDecoration(labelText: 'Email'),
              ),
              const SizedBox(height: AppSpacing.md),
              TextField(
                controller: passwordController,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Password'),
              ),
              if (error != null) ...[
                const SizedBox(height: AppSpacing.md),
                Text(
                  error!,
                  style: AppText.bodySmall.copyWith(color: Colors.red),
                ),
              ],
              const SizedBox(height: AppSpacing.xl),

              FilledButton(
                onPressed: loading ? null : () => submit(isSignUp: false),
                child: loading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Log in'),
              ),
              const SizedBox(height: AppSpacing.sm),
              TextButton(
                onPressed: loading ? null : () => submit(isSignUp: true),
                child: const Text('Create an account'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
