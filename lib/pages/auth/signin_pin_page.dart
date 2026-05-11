import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../blocs/auth_bloc.dart';
import '../../di.dart';
import '../../services/auth_service.dart';
import '../../shared/widgets/app_numpad.dart';

class SignInPinPage extends StatefulWidget {
  const SignInPinPage({super.key});

  @override
  State<SignInPinPage> createState() => _SignInPinPageState();
}

class _SignInPinPageState extends State<SignInPinPage> {
  String _pin = '';
  String _confirm = '';
  bool _confirming = false;
  bool? _hasPin; // null = loading
  String? _error;

  @override
  void initState() {
    super.initState();
    _checkPin();
  }

  Future<void> _checkPin() async {
    final has = await sl<AuthService>().hasPin();
    if (mounted) setState(() => _hasPin = has);
  }

  void _onDigit(String d) {
    if (_hasPin == null) return;
    setState(() {
      _error = null;
      if (_hasPin!) {
        // Verify mode
        if (_pin.length < 4) {
          _pin += d;
          if (_pin.length == 4) _verify();
        }
      } else {
        // Create mode
        if (!_confirming) {
          if (_pin.length < 4) {
            _pin += d;
            if (_pin.length == 4) _confirming = true;
          }
        } else {
          if (_confirm.length < 4) {
            _confirm += d;
            if (_confirm.length == 4) _saveAndLogin();
          }
        }
      }
    });
  }

  void _onDelete() {
    setState(() {
      _error = null;
      if (_hasPin ?? false) {
        if (_pin.isNotEmpty) {
          _pin = _pin.substring(0, _pin.length - 1);
        }
      } else {
        if (_confirming) {
          if (_confirm.isNotEmpty) {
            _confirm = _confirm.substring(0, _confirm.length - 1);
          } else {
            _confirming = false;
            _pin = _pin.substring(0, _pin.length - 1);
          }
        } else if (_pin.isNotEmpty) {
          _pin = _pin.substring(0, _pin.length - 1);
        }
      }
    });
  }

  void _verify() {
    context.read<AuthBloc>().add(AuthPinLoginRequested(_pin));
  }

  Future<void> _saveAndLogin() async {
    if (_pin != _confirm) {
      setState(() {
        _error = "PINs don't match. Try again.";
        _pin = '';
        _confirm = '';
        _confirming = false;
      });
      return;
    }
    await sl<AuthService>().setupPin(_pin);
    if (mounted) {
      context.read<AuthBloc>().add(AuthPinLoginRequested(_pin));
    }
  }

  String get _title {
    if (_hasPin == null) return '';
    if (_hasPin!) return 'Enter your PIN';
    return _confirming ? 'Confirm your PIN' : 'Create a PIN';
  }

  String get _subtitle {
    if (_hasPin == null) return '';
    if (_hasPin!) return '4-digit code';
    return _confirming
        ? 'Enter the same 4 digits again'
        : 'No PIN set up yet — create one to continue';
  }

  String get _currentInput =>
      (_hasPin ?? false) ? _pin : (_confirming ? _confirm : _pin);

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthAuthenticated) {
          context.go('/home');
        } else if (state is AuthFailure) {
          setState(() {
            _error = state.message;
            _pin = '';
            _confirm = '';
            _confirming = false;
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
          child: _hasPin == null
              ? const Center(child: CircularProgressIndicator())
              : BlocBuilder<AuthBloc, AuthState>(
                  builder: (context, state) {
                    final isLoading = state is AuthLoading;

                    return Padding(
                      padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
                      child: Column(
                        children: [
                          const SizedBox(height: 20),
                          const Icon(Icons.grid_view_rounded,
                              size: 48, color: Colors.black54),
                          const SizedBox(height: 16),
                          Text(
                            _title,
                            style: const TextStyle(
                                fontSize: 24, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _subtitle,
                            style: TextStyle(
                                fontSize: 13, color: Colors.grey[500]),
                            textAlign: TextAlign.center,
                          ),
                          if (_error != null) ...[
                            const SizedBox(height: 10),
                            Text(_error!,
                                style: const TextStyle(
                                    color: Colors.red, fontSize: 13)),
                          ],
                          const SizedBox(height: 32),
                          if (isLoading)
                            const CircularProgressIndicator()
                          else ...[
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(
                                4,
                                (i) => AnimatedContainer(
                                  duration: const Duration(milliseconds: 150),
                                  width: 14,
                                  height: 14,
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 10),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: i < _currentInput.length
                                        ? primary
                                        : Colors.grey[300],
                                  ),
                                ),
                              ),
                            ),
                            const Spacer(),
                            AppNumpad(
                                onDigit: _onDigit, onDelete: _onDelete),
                            const SizedBox(height: 16),
                            TextButton(
                              onPressed: () =>
                                  context.go('/signin/password'),
                              child: const Text(
                                  'Use password instead →'),
                            ),
                          ],
                        ],
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }
}
