import 'dart:ui';
import 'package:flutter/material.dart';

class GlassCard extends StatelessWidget {
  final Widget child;
  final double? width;
  final EdgeInsetsGeometry? padding;
  final double borderRadius;
  final double opacity;
  final double blurStrength;

  const GlassCard({
    super.key,  // ✅ Added super parameter
    required this.child,
    this.width,
    this.padding,
    this.borderRadius = 50,
    this.opacity = 0.35,
    this.blurStrength = 15,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blurStrength, sigmaY: blurStrength),
        child: Container(
          width: width,
          padding: padding ?? const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: opacity),  // ✅ Fixed
            borderRadius: BorderRadius.circular(borderRadius),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.4),  // ✅ Fixed
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}