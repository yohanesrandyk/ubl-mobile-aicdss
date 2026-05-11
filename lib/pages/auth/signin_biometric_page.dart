import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:local_auth/local_auth.dart';

import '../../blocs/auth_bloc.dart';
import '../../di.dart';
import '../../services/auth_service.dart';

class SignInBiometricPage extends StatefulWidget {
  const SignInBiometricPage({super.key});

  @override
  State<SignInBiometricPage> createState() => _SignInBiometricPageState();
}

class _SignInBiometricPageState extends State<SignInBiometricPage> {
  final _auth = LocalAuthentication();

  _BiometricState _state = _BiometricState.idle;
  String? _error;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _authenticate());
  }

  Future<void> _authenticate() async {
    setState(() {
      _state = _BiometricState.prompting;
      _error = null;
    });

    // Check there's a stored session first.
    final hasSession = await sl<AuthService>().hasSession();
    if (!mounted) return;
    if (!hasSession) {
      setState(() {
        _state = _BiometricState.error;
        _error =
            'No saved session. Please sign in with your password first.';
      });
      return;
    }

    // Check biometric availability.
    final canAuth = await _auth.canCheckBiometrics ||
        await _auth.isDeviceSupported();
    if (!mounted) return;
    if (!canAuth) {
      setState(() {
        _state = _BiometricState.error;
        _error = 'Biometric authentication is not available on this device.';
      });
      return;
    }

    // Prompt the user.
    try {
      final didAuth = await _auth.authenticate(
        localizedReason: 'Authenticate to sign in to Yor',
        options: const AuthenticationOptions(
          biometricOnly: false,
          stickyAuth: true,
        ),
      );
      if (!mounted) return;
      if (didAuth) {
        setState(() => _state = _BiometricState.success);
        context.read<AuthBloc>().add(const AuthBiometricLoginRequested());
      } else {
        setState(() {
          _state = _BiometricState.error;
          _error = 'Authentication cancelled.';
        });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _state = _BiometricState.error;
        _error = 'Authentication failed. Please try again.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthAuthenticated) {
          context.go('/home');
        } else if (state is AuthFailure) {
          setState(() {
            _state = _BiometricState.error;
            _error = state.message;
          });
        }
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => context.go('/signin'),
          ),
          elevation: 0,
          backgroundColor: Colors.transparent,
        ),
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: _state == _BiometricState.success
                        ? Icon(Icons.check_circle_outline,
                            key: const ValueKey('ok'),
                            size: 72,
                            color: Colors.green[400])
                        : _state == _BiometricState.error
                            ? Icon(Icons.error_outline,
                                key: const ValueKey('err'),
                                size: 72,
                                color: Colors.red[400])
                            : Icon(
                                Icons.fingerprint,
                                key: const ValueKey('fp'),
                                size: 72,
                                color: _state == _BiometricState.prompting
                                    ? primary
                                    : Colors.grey[400],
                              ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    _state == _BiometricState.prompting
                        ? 'Waiting for biometric…'
                        : _state == _BiometricState.success
                            ? 'Verified!'
                            : 'Biometric sign-in',
                    style: const TextStyle(
                        fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _error ??
                        'Touch the sensor or use Face ID to sign in',
                    style:
                        TextStyle(fontSize: 14, color: Colors.grey[500]),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 36),
                  if (_state == _BiometricState.prompting ||
                      _state == _BiometricState.success)
                    const CircularProgressIndicator()
                  else ...[
                    ElevatedButton(
                      onPressed: _authenticate,
                      child: const Text('Try again'),
                    ),
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: () => context.go('/signin/password'),
                      child: const Text('Use password instead →'),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

enum _BiometricState { idle, prompting, success, error }
