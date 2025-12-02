import 'package:flutter/material.dart';
import '../widgets/app_logo.dart';
import '../widgets/app_text_field.dart';
import '../widgets/app_buttons.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _loginCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  void _submit() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Успішна авторизація')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  const AppLogo(),
                  const SizedBox(height: 24),
                  AppTextField(
                    controller: _loginCtrl,
                    labelText: 'Email',
                    hintText: 'Введіть email',
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) => (v == null || v.isEmpty) ? 'Введіть логін' : null,
                  ),
                  const SizedBox(height: 12),
                  AppTextField(
                    controller: _loginCtrl,
                    labelText: 'Логін або Email',
                    hintText: 'Введіть логін або email',
                    obscureText: true,
                    validator: (v) => (v == null || v.length < 6) ? 'Пароль ≥ 6 символів' : null,
                  ),
                  const SizedBox(height: 16),
                  PrimaryButton(text: 'Увійти', onPressed: _submit),
                  const SizedBox(height: 8),
                  SecondaryButton(
                    text: 'Зареєструватись',
                    onPressed: () => Navigator.pushNamed(context, '/register'),
                  ),
                  TextButton(
                    onPressed: () => Navigator.pushNamed(context, '/reset'),
                    child: const Text('Забули пароль?'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}