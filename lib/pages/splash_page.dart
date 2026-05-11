import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../shared/widgets/app_button.dart';
import '../shared/widgets/app_text.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const YorHeader(),
              const SizedBox(height: 24),
              const OutlinedTextBox('💬  Chat about symptoms'),
              const SizedBox(height: 10),
              const OutlinedTextBox('📊  Track patterns over time'),
              const SizedBox(height: 10),
              const OutlinedTextBox('📚  Learn what helps'),
              const SizedBox(height: 48),
              AppOutlinedButton(
                label: "Let's go →",
                onPressed: () => context.go('/signin-new'),
              ),
              const SizedBox(height: 16),
              AppLinkRow(
                prefix: 'Returning? ',
                linkText: 'Sign in',
                onTap: () => context.go('/signin'),
              ),
              const SizedBox(height: 24),
              const AppDisclaimer(),
            ],
          ),
        ),
      ),
    );
  }
}
