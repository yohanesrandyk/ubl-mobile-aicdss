import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../blocs/analysis_bloc.dart';
import '../../blocs/auth_bloc.dart';
import '../../models/user.dart';
import '../../shared/widgets/app_circle_image.dart';
import '../../shared/widgets/app_text.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  void initState() {
    super.initState();
    context.read<AuthBloc>().add(const AuthCheckRequested());
    context.read<AnalysisBloc>().add(const AnalysisHistoryLoad());
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthUnauthenticated) {
          context.go('/signin-new');
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: BlocBuilder<AuthBloc, AuthState>(
            builder: (context, authState) {
              if (authState is AuthLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              final user = authState is AuthAuthenticated ? authState.user : null;
              return ListView(
                padding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
                children: [
                  _HeroCard(user: user),
                  const SizedBox(height: 16),
                  if (user != null) ...[
                    const AppSectionLabel('HEALTH INFO'),
                    const SizedBox(height: 8),
                    _HealthInfoCard(user: user),
                    const SizedBox(height: 16),
                  ],
                  const AppSectionLabel('SETTINGS'),
                  const SizedBox(height: 8),
                  _SettingRow(emoji: '🔔', label: 'Notifications', value: 'on', onTap: () {}),
                  const SizedBox(height: 8),
                  _SettingRow(emoji: '🌐', label: 'Language', value: 'EN', onTap: () {}),
                  const SizedBox(height: 8),
                  _SettingRow(emoji: '🔒', label: 'Privacy', value: '→', onTap: () {}),
                  const SizedBox(height: 8),
                  _SettingRow(
                    emoji: '🚪',
                    label: 'Sign out',
                    value: '→',
                    onTap: () =>
                        context.read<AuthBloc>().add(const AuthLogoutRequested()),
                    danger: true,
                  ),
                  const SizedBox(height: 20),
                  const AppDisclaimer(),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

// ── Hero card ─────────────────────────────────────────────────

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.user});

  final User? user;

  static int? _age(DateTime? dob) {
    if (dob == null) return null;
    final now = DateTime.now();
    int age = now.year - dob.year;
    if (now.month < dob.month ||
        (now.month == dob.month && now.day < dob.day)) {
      age--;
    }
    return age;
  }

  static String _subtitle(User user) {
    final age = _age(user.dateOfBirth);
    final gender = user.gender != null
        ? _capitalize(user.gender!.toLowerCase())
        : null;
    if (age != null && gender != null) return '$age · $gender';
    if (age != null) return '$age years old';
    if (gender != null) return gender;
    return user.email;
  }

  static String _capitalize(String s) =>
      s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    final username = user?.username ?? '…';
    final initial = username.isNotEmpty ? username[0].toUpperCase() : '?';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: primary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: primary),
      ),
      child: Column(
        children: [
          AppCircleImage(initials: initial, size: 70, foregroundColor: primary),
          const SizedBox(height: 8),
          Text(
            username,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 2),
          Text(
            user != null ? _subtitle(user!) : '',
            style: TextStyle(fontSize: 13, color: Colors.grey[500]),
          ),
          const SizedBox(height: 14),
          BlocBuilder<AnalysisBloc, AnalysisState>(
            builder: (context, state) {
              final count = state is AnalysisHistoryLoaded
                  ? state.history.length
                  : (state is AnalysisHistoryLoading ? null : 0);
              return Row(
                children: [
                  _StatBox(
                    value: count != null ? '$count' : '…',
                    label: 'check-ins',
                  ),
                  const SizedBox(width: 8),
                  _StatBox(
                    value: user?.height != null
                        ? '${user!.height!.toStringAsFixed(0)} cm'
                        : '—',
                    label: 'height',
                  ),
                  const SizedBox(width: 8),
                  _StatBox(
                    value: user?.weight != null
                        ? '${user!.weight!.toStringAsFixed(0)} kg'
                        : '—',
                    label: 'weight',
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _StatBox extends StatelessWidget {
  const _StatBox({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            Text(value,
                style: const TextStyle(
                    fontSize: 15, fontWeight: FontWeight.bold)),
            const SizedBox(height: 2),
            Text(label,
                style: TextStyle(fontSize: 10, color: Colors.grey[500])),
          ],
        ),
      ),
    );
  }
}

// ── Health info card ──────────────────────────────────────────

class _HealthInfoCard extends StatelessWidget {
  const _HealthInfoCard({required this.user});

  final User user;

  static String _format(String? value) => value?.isNotEmpty == true ? value! : '—';

  static String _smoking(String? v) {
    switch (v) {
      case 'NEVER': return 'Never smoked';
      case 'FORMER': return 'Former smoker';
      case 'CURRENT': return 'Current smoker';
      default: return '—';
    }
  }

  static String _activity(String? v) {
    switch (v) {
      case 'SEDENTARY': return 'Sedentary';
      case 'LIGHT': return 'Lightly active';
      case 'MODERATE': return 'Moderately active';
      case 'ACTIVE': return 'Very active';
      default: return '—';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Theme.of(context).colorScheme.outline),
      ),
      child: Column(
        children: [
          _InfoRow(emoji: '🩸', label: 'Blood type', value: _format(user.bloodType)),
          _divider(context),
          _InfoRow(emoji: '🌿', label: 'Allergies', value: _format(user.allergies)),
          _divider(context),
          _InfoRow(emoji: '💊', label: 'Chronic conditions', value: _format(user.chronicConditions)),
          _divider(context),
          _InfoRow(emoji: '🚭', label: 'Smoking', value: _smoking(user.smokingStatus)),
          _divider(context),
          _InfoRow(emoji: '🏃', label: 'Activity', value: _activity(user.activityLevel)),
        ],
      ),
    );
  }

  Widget _divider(BuildContext context) => Divider(
        height: 1,
        indent: 16,
        endIndent: 16,
        color: Theme.of(context).colorScheme.outline,
      );
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.emoji, required this.label, required this.value});

  final String emoji;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 16)),
          const SizedBox(width: 10),
          Expanded(
            child: Text(label,
                style: const TextStyle(fontSize: 13)),
          ),
          Text(
            value,
            style: TextStyle(
                fontSize: 13,
                color: value == '—' ? Colors.grey[400] : null,
                fontWeight: value == '—' ? null : FontWeight.w500),
          ),
        ],
      ),
    );
  }
}

// ── Settings row ──────────────────────────────────────────────

class _SettingRow extends StatelessWidget {
  const _SettingRow({
    required this.emoji,
    required this.label,
    required this.value,
    required this.onTap,
    this.danger = false,
  });

  final String emoji;
  final String label;
  final String value;
  final VoidCallback onTap;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final color = danger ? Colors.red : null;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: danger
                ? Colors.red.withValues(alpha: 0.4)
                : Theme.of(context).colorScheme.outline,
          ),
        ),
        child: Row(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 18)),
            const SizedBox(width: 12),
            Expanded(
              child: Text(label, style: TextStyle(fontSize: 14, color: color)),
            ),
            Text(value,
                style: TextStyle(
                    fontSize: 13, color: color ?? Colors.grey[400])),
          ],
        ),
      ),
    );
  }
}
