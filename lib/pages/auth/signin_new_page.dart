import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../shared/widgets/app_button.dart';
import '../../shared/widgets/app_text.dart';

class SignInNewPage extends StatelessWidget {
  const SignInNewPage({super.key});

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
              const SizedBox(height: 32),
              AppButton(
                label: '✨  Create my account',
                onPressed: () => context.go('/signup'),
              ),
              const SizedBox(height: 16),
              const AppDividerLabel(),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AppSocialBox(label: '', onTap: () {}),
                  const SizedBox(width: 10),
                  AppSocialBox(label: 'G', onTap: () {}),
                  const SizedBox(width: 10),
                  AppSocialBox(label: '✉', onTap: () {}),
                ],
              ),
              const SizedBox(height: 40),
              const Divider(),
              const SizedBox(height: 12),
              AppLinkRow(
                prefix: 'Returning? ',
                linkText: 'Sign in',
                onTap: () => context.go('/signin'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
