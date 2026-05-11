import 'package:flutter/material.dart';

import '../../core/app_theme.dart';

enum BadgeStatus { success, warning, error, info }

class AppBadge extends StatelessWidget {
  const AppBadge({super.key, required this.label, required this.status});

  final String label;
  final BadgeStatus status;

  Color get _color => switch (status) {
        BadgeStatus.success => AppTheme.severityLow,
        BadgeStatus.warning => AppTheme.severityMedium,
        BadgeStatus.error => AppTheme.severityCritical,
        BadgeStatus.info => const Color(0xFF0288D1),
      };

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: _color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: _color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
