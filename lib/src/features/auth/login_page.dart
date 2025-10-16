import 'package:flutter/material.dart';
import 'package:forui/forui.dart';
import 'package:provider/provider.dart';

import '../../core/api/api_client.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: const LoginForm(),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Form(
    key: _formKey,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        FTextFormField.email(
          controller: _emailController,
          hint: 'janedoe@foruslabs.com',
          autovalidateMode: AutovalidateMode.onUserInteraction,
          validator: (value) => (value?.contains('@') ?? false)
              ? null
              : 'Please enter a valid email.',
        ),
        const SizedBox(height: 10),
        FTextFormField.password(
          controller: _passwordController,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          validator: (value) => 6 <= (value?.length ?? 0)
              ? null
              : 'Password must be at least 6 characters long.',
        ),
        const SizedBox(height: 20),
        FButton(
          onPress: _isSubmitting
              ? null
              : () async {
                  if (!_formKey.currentState!.validate()) {
                    return; // Form is invalid.
                  }

                  setState(() => _isSubmitting = true);
                  try {
                    final apiClient = Provider.of<ApiClient>(
                      context,
                      listen: false,
                    );
                    await apiClient.login(
                      email: _emailController.text.trim(),
                      password: _passwordController.text,
                    );

                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Login successful')),
                      );
                      // Navigate to home (replace current route)
                      Navigator.of(context).pushReplacementNamed('/');
                    }
                  } catch (e) {
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Login failed: ${e.toString()}'),
                        ),
                      );
                    }
                  } finally {
                    if (mounted) setState(() => _isSubmitting = false);
                  }
                },
          child: _isSubmitting
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('Login'),
        ),
      ],
    ),
  );
}
