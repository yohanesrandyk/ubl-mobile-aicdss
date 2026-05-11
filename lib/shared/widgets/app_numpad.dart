import 'package:flutter/material.dart';

class AppNumpad extends StatelessWidget {
  const AppNumpad({
    super.key,
    required this.onDigit,
    required this.onDelete,
  });

  final void Function(String digit) onDigit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _row(context, ['1', '2', '3']),
        const SizedBox(height: 8),
        _row(context, ['4', '5', '6']),
        const SizedBox(height: 8),
        _row(context, ['7', '8', '9']),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(width: 88),
            const SizedBox(width: 8),
            _NumKey(label: '0', onTap: () => onDigit('0')),
            const SizedBox(width: 8),
            SizedBox(
              width: 88,
              height: 60,
              child: TextButton(
                onPressed: onDelete,
                style: TextButton.styleFrom(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
                child: Icon(Icons.backspace_outlined,
                    color: Theme.of(context).colorScheme.onSurface),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _row(BuildContext context, List<String> labels) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: labels
          .map((l) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: _NumKey(label: l, onTap: () => onDigit(l)),
              ))
          .toList(),
    );
  }
}

class _NumKey extends StatelessWidget {
  const _NumKey({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 88,
      height: 60,
      child: TextButton(
        onPressed: onTap,
        style: TextButton.styleFrom(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14)),
          backgroundColor:
              Theme.of(context).colorScheme.surfaceContainerHighest,
        ),
        child: Text(
          label,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}
