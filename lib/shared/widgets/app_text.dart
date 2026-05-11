import 'package:flutter/material.dart';

class YorHeader extends StatelessWidget {
  const YorHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return Column(
      children: [
        CircleAvatar(
          radius: 50,
          backgroundColor: primary.withValues(alpha: 0.12),
          child: Icon(Icons.eco, size: 50, color: primary),
        ),
        const SizedBox(height: 20),
        const Text(
          "Hey, I'm Yor 🌱",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 6),
        Text(
          'Your gut-health buddy.',
          style: TextStyle(fontSize: 14, color: Colors.grey[600]),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}

class AppLinkRow extends StatelessWidget {
  const AppLinkRow({
    super.key,
    required this.prefix,
    required this.linkText,
    required this.onTap,
  });

  final String prefix;
  final String linkText;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(prefix, style: TextStyle(fontSize: 13, color: Colors.grey[600])),
        GestureDetector(
          onTap: onTap,
          child: Text(
            linkText,
            style: TextStyle(fontSize: 13, color: primary, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}

class AppDividerLabel extends StatelessWidget {
  const AppDividerLabel({super.key, this.label = 'or'});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: Divider()),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[500])),
        ),
        const Expanded(child: Divider()),
      ],
    );
  }
}

class AppDisclaimer extends StatelessWidget {
  const AppDisclaimer({
    super.key,
    this.text = 'Not a medical diagnosis · for guidance only',
  });

  final String text;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _DashedRectPainter(color: Colors.red.shade300, radius: 8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.red.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          text,
          style: TextStyle(fontSize: 11, color: Colors.red.shade400),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}

class _DashedRectPainter extends CustomPainter {
  const _DashedRectPainter({required this.color, required this.radius});

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;

    final path = Path()
      ..addRRect(RRect.fromLTRBR(0, 0, size.width, size.height, Radius.circular(radius)));

    const dashLen = 5.0;
    const gapLen = 4.0;
    for (final m in path.computeMetrics()) {
      double d = 0;
      while (d < m.length) {
        canvas.drawPath(m.extractPath(d, (d + dashLen).clamp(0, m.length)), paint);
        d += dashLen + gapLen;
      }
    }
  }

  @override
  bool shouldRepaint(_DashedRectPainter old) => old.color != color || old.radius != radius;
}

class AppSectionLabel extends StatelessWidget {
  const AppSectionLabel(this.text, {super.key, this.color, this.fontSize = 10});

  final String text;
  final Color? color;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: fontSize,
        fontWeight: FontWeight.w600,
        color: color ?? Colors.grey[500],
        letterSpacing: 0.5,
      ),
    );
  }
}

class OutlinedTextBox extends StatelessWidget {
  const OutlinedTextBox(this.text,
      {super.key,
      this.backgroundColor = Colors.transparent,
      this.fontSize = 12,
      this.icon});

  final String text;
  final Color? backgroundColor;
  final IconData? icon;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Theme.of(context).colorScheme.outline, width: 1),
        ),
        child: icon != null
            ? Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(icon, size: 18),
                  const SizedBox(width: 8),
                  Text(
                    text,
                    style: TextStyle(fontSize: fontSize),
                  ),
                ],
              )
            : Text(
                text,
                style: TextStyle(fontSize: fontSize),
              ));
  }
}
