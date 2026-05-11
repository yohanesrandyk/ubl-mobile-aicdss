import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:local_auth/local_auth.dart';

import '../../di.dart';
import '../../services/auth_service.dart';
import '../../shared/widgets/app_card.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  bool? _pinSetUp;
  bool? _biometricAvailable;

  @override
  void initState() {
    super.initState();
    _checkAvailability();
  }

  Future<void> _checkAvailability() async {
    final authService = sl<AuthService>();
    final localAuth = LocalAuthentication();
    final results = await Future.wait([
      authService.hasPin(),
      localAuth.isDeviceSupported(),
    ]);
    if (mounted) {
      setState(() {
        _pinSetUp = results[0];
        _biometricAvailable = results[1];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Center(
                child: Icon(Icons.eco, size: 48),
              ),
              const SizedBox(height: 16),
              const Text(
                'Welcome back 👋',
                style:
                    TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 6),
              Text(
                'How would you like to sign in?',
                style: TextStyle(fontSize: 14, color: Colors.grey[500]),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              AppOptionTile(
                emoji: '☺',
                label: 'Use biometrics',
                sub: _biometricAvailable == null
                    ? 'checking…'
                    : _biometricAvailable!
                        ? 'Face ID / Fingerprint'
                        : 'not available on this device',
                onTap: _biometricAvailable == true
                    ? () => context.go('/signin/biometric')
                    : null,
              ),
              const SizedBox(height: 10),
              AppOptionTile(
                emoji: '⊞',
                label: 'Enter PIN',
                sub: _pinSetUp == null
                    ? 'checking…'
                    : _pinSetUp!
                        ? '4-digit code'
                        : 'not set up yet — tap to create one',
                onTap: () => context.go('/signin/pin'),
              ),
              const SizedBox(height: 10),
              AppOptionTile(
                emoji: '⚷',
                label: 'Use password',
                sub: 'username & password',
                onTap: () => context.go('/signin/password'),
              ),
              const Spacer(),
              const Divider(),
              const SizedBox(height: 12),
              GestureDetector(
                onTap: () => context.go('/signin-new'),
                child: RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: TextStyle(fontSize: 13, color: Colors.grey[500]),
                    children: [
                      const TextSpan(text: 'Not you? '),
                      TextSpan(
                        text: 'Use a different account',
                        style: TextStyle(
                            color: primary, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
