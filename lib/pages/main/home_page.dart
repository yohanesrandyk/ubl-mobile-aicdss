import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../shared/widgets/app_button.dart';
import '../../shared/widgets/app_circle_image.dart';
import '../../shared/widgets/app_text.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  String get _greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'good morning ☀';
    if (hour < 17) return 'good afternoon 🌤';
    return 'good evening 🌙';
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(_greeting, style: TextStyle(fontSize: 12, color: Colors.grey[500])),
                Row(
                  children: [
                    _PillIcon(label: '🔔', onTap: () {}),
                    const SizedBox(width: 6),
                    const AppCircleImage(initials: 'A', size: 32),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 14),
            _MascotCard(primary: primary, onTap: () => context.go('/analysis')),
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                AppChip(label: '🤢  nausea', onTap: () => context.go('/analysis')),
                AppChip(label: '🔥  heartburn', onTap: () => context.go('/analysis')),
                AppChip(label: '💩  …', onTap: () => context.go('/analysis')),
                AppChip(label: '+ more', accent: true, onTap: () => context.go('/analysis')),
              ],
            ),
            const SizedBox(height: 10),
            const _LastCheckinBox(),
            const SizedBox(height: 16),
            const AppDisclaimer(),
          ],
        ),
      ),
    );
  }
}

class _MascotCard extends StatelessWidget {
  const _MascotCard({required this.primary, required this.onTap});

  final Color primary;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: primary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: primary),
        boxShadow: [BoxShadow(color: primary, offset: const Offset(3, 3), blurRadius: 0)],
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 39,
            backgroundColor: primary.withValues(alpha: 0.15),
            child: Icon(Icons.eco, size: 40, color: primary),
          ),
          const SizedBox(height: 10),
          const Text(
            "How's your\ntummy today?",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, height: 1.05),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Text(
            'Tap to start a quick chat ↓',
            style: TextStyle(fontSize: 13, color: Colors.grey[500]),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onTap,
              style: ElevatedButton.styleFrom(shape: const StadiumBorder()),
              child: const Text('● Start Symptom Analysis'),
            ),
          ),
        ],
      ),
    );
  }
}

class _LastCheckinBox extends StatelessWidget {
  const _LastCheckinBox();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Theme.of(context).colorScheme.outline),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppSectionLabel('LAST CHECK-IN'),
              SizedBox(height: 2),
              Text('Gastritis · 65%', style: TextStyle(fontSize: 14)),
            ],
          ),
          Text('2d ago', style: TextStyle(fontSize: 12, color: Colors.grey[400])),
        ],
      ),
    );
  }
}

class _PillIcon extends StatelessWidget {
  const _PillIcon({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: Theme.of(context).colorScheme.outline),
        ),
        child: Text(label, style: const TextStyle(fontSize: 16)),
      ),
    );
  }
}
