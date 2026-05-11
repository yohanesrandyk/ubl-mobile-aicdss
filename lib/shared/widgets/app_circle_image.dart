import 'package:flutter/material.dart';

class AppCircleImage extends StatelessWidget {
  const AppCircleImage({
    super.key,
    this.url,
    this.initials,
    this.icon,
    this.size = 48,
    this.backgroundColor,
    this.foregroundColor,
  });

  final String? url;
  final String? initials;
  final IconData? icon;
  final double size;
  final Color? backgroundColor;
  final Color? foregroundColor;

  @override
  Widget build(BuildContext context) {
    final bg = backgroundColor ??
        Theme.of(context).colorScheme.primary.withValues(alpha: 0.15);
    final fg = foregroundColor ?? Theme.of(context).colorScheme.primary;

    return SizedBox(
      width: size,
      height: size,
      child: CircleAvatar(
        radius: size / 2,
        backgroundImage: url != null ? NetworkImage(url!) : null,
        backgroundColor: bg,
        onBackgroundImageError: url != null ? (_, __) {} : null,
        child: url == null
            ? icon != null
                ? Icon(icon, size: size * 0.5, color: fg)
                : Text(
                    initials?.isNotEmpty == true
                        ? initials!.substring(0, 1).toUpperCase()
                        : '?',
                    style: TextStyle(
                      fontSize: size * 0.38,
                      fontWeight: FontWeight.bold,
                      color: fg,
                    ),
                  )
            : null,
      ),
    );
  }
}
