import 'package:flutter/material.dart';
import '../widgets/app_logo.dart';
import '../widgets/app_text_field.dart';
import '../widgets/app_buttons.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _loginCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _obscurePassword = true;

  void _submit() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Реєстрація успішна')),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Реєстрація')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const AppLogo(),
                const SizedBox(height: 24),
                AppTextField(
                  controller: _nameCtrl,
                  labelText: 'Логін або Email',
                  hintText: 'Email',
                  validator: (v) =>
                  (v == null || v.trim().length < 2) ? '28' : null,
                  obscureText: false,
                ),
                const SizedBox(height: 12),
                AppTextField(
                  controller: _loginCtrl,
                  labelText: 'Логін або Email',
                  hintText: 'Введіть логін або email',
                  keyboardType: TextInputType.emailAddress,
                  validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Введіть логін' : null,
                  obscureText: false,
                ),
                const SizedBox(height: 12),
                AppTextField(
                  controller: _passCtrl,
                  labelText: 'Пароль',
                  hintText: 'Введіть пароль',
                  obscureText: _obscurePassword,
                  validator: (v) {
                    if (v == null || v.isEmpty) {
                      return 'Введіть пароль';
                    } else if (v.length < 8) {
                      return 'Пароль має бути не менше 8 символів';
                    }
                    return null;
                  },
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword ? Icons.visibility : Icons.visibility_off,
                      color: Theme.of(context).primaryColorDark,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  ),
                ),
                const SizedBox(height: 16),
                PrimaryButton(text: 'Підтвердити реєстрацію', onPressed: _submit),
                const SizedBox(height: 8),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Повернутись до авторизації'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
