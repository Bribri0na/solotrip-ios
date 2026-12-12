import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../main.dart';   

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();     // 读取输入框的内容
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
        await supabase.auth.signInWithPassword(email: email, password: password);
      }
      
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
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,  
            children: [
              const Text('🦕', textAlign: TextAlign.center, style: TextStyle(fontSize: 56)),
              const Text('SoloMate',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800)),
              const SizedBox(height: 32),
              TextField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,  
                autocorrect: false,
                decoration: const InputDecoration(labelText: 'Email', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: passwordController,
                obscureText: true,   
                decoration: const InputDecoration(labelText: 'Password', border: OutlineInputBorder()),
              ),
              if (error != null) ...[
                const SizedBox(height: 12),
                Text(error!, style: const TextStyle(color: Colors.red)),
              ],
              const SizedBox(height: 24),
              FilledButton(
                onPressed: loading ? null : () => submit(isSignUp: false),   
                child: loading
                    ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
                    : const Text('Log in'),
              ),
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