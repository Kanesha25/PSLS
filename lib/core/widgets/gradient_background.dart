import 'package:flutter/material.dart';

class GradientBackground extends StatelessWidget {
  final Widget child;
  final List<Color>? colors;
  final AlignmentGeometry? begin;
  final AlignmentGeometry? end;

  const GradientBackground({
    super.key,  // ✅ Added super parameter
    required this.child,
    this.colors,
    this.begin,
    this.end,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: begin ?? const Alignment(-0.39, -0.92),
          end: end ?? const Alignment(0.39, 0.92),
          colors: colors ?? const [Color(0xFFF5F9FC), Color(0xFFAFF7FB)],
        ),
      ),
      child: child,
    );
  }
}