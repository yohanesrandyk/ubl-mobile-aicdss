import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../blocs/auth_bloc.dart';
import '../../shared/widgets/app_input.dart';
import '../../shared/widgets/app_text.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  int _step = 0;

  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  static const _titles = ['Almost there', 'Almost there', 'Almost there', 'Last step'];
  static const _labels = ['ABOUT YOU', 'YOUR ACCOUNT', 'YOUR ACCOUNT', 'YOUR ACCOUNT'];
  static const _questions = [
    'What should we\ncall you?',
    "What's your\nemail address?",
    'Set a password',
    'One more time?',
  ];
  static const _hints = ['Username', 'you@example.com', 'Password', 'Confirm password'];
  static const _helpers = [
    '↑ this is private to you · you can change it later',
    '↑ used to log in · never shared',
    '↑ 8+ characters · mix of letters & numbers',
    '',
  ];

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  TextEditingController get _currentController => [
        _usernameController,
        _emailController,
        _passwordController,
        _confirmController,
      ][_step];

  String? _validate() {
    switch (_step) {
      case 0:
        if (_usernameController.text.trim().isEmpty) return 'Username is required';
      case 1:
        if (!_emailController.text.contains('@')) return 'Enter a valid email';
      case 2:
        if (_passwordController.text.length < 8) return 'Password must be 8+ characters';
      case 3:
        if (_confirmController.text != _passwordController.text) {
          return 'Passwords do not match';
        }
    }
    return null;
  }

  void _next(BuildContext context) {
    final error = _validate();
    if (error != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error)));
      return;
    }
    if (_step < 3) {
      setState(() => _step++);
    } else {
      context.read<AuthBloc>().add(AuthRegisterRequested(
            _usernameController.text.trim(),
            _emailController.text.trim(),
            _passwordController.text,
          ));
    }
  }

  void _skip() {
    if (_step < 3) setState(() => _step++);
  }

  void _back(BuildContext context) {
    if (_step > 0) {
      setState(() => _step--);
    } else {
      context.go('/signin-new');
    }
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    final isPassword = _step == 2 || _step == 3;
    final isLast = _step == 3;

    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthAuthenticated) {
          context.go('/home');
        } else if (state is AuthFailure) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      builder: (context, state) {
        final isLoading = state is AuthLoading;

        return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            foregroundColor: Colors.black,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: isLoading ? null : () => _back(context),
            ),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_titles[_step], style: const TextStyle(fontSize: 15)),
                const SizedBox(height: 4),
                ClipRRect(
                  borderRadius: BorderRadius.circular(2),
                  child: LinearProgressIndicator(
                    value: (_step + 1) / 4,
                    backgroundColor: Colors.grey[200],
                    color: primary,
                    minHeight: 3,
                  ),
                ),
              ],
            ),
            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Center(
                  child: Text(
                    '${_step + 1}/4',
                    style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                  ),
                ),
              ),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppSectionLabel(_labels[_step], color: primary, fontSize: 11),
                const SizedBox(height: 8),
                Text(
                  _questions[_step],
                  style: const TextStyle(
                      fontSize: 28, fontWeight: FontWeight.bold, height: 1.15),
                ),
                const SizedBox(height: 24),
                AppHintField(
                  hint: _hints[_step],
                  controller: _currentController,
                  obscure: isPassword,
                  autofocus: true,
                  keyboardType:
                      _step == 1 ? TextInputType.emailAddress : null,
                  onSubmitted: (_) => _next(context),
                ),
                if (_helpers[_step].isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    _helpers[_step],
                    style: TextStyle(fontSize: 11, color: Colors.grey[400]),
                  ),
                ],
                const Spacer(),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: isLoading ? null : _skip,
                        child: const Text('Skip'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      flex: 2,
                      child: ElevatedButton(
                        onPressed: isLoading ? null : () => _next(context),
                        child: isLoading
                            ? const SizedBox(
                                height: 18,
                                width: 18,
                                child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white),
                              )
                            : Text(isLast ? 'Create account →' : 'Next →'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        );
      },
    );
  }
}
