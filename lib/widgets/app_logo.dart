import 'package:flutter/material.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset('assets/logo.png', height: 96),
        const SizedBox(height: 12),
        Text('Lab08 Auth', style: Theme.of(context).textTheme.headlineMedium),
      ],
    );
  }
}