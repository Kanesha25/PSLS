import 'package:flutter/material.dart';
import 'gradient_background.dart';

class ResponsiveScreenWrapper extends StatelessWidget {
  final Widget child;
  final bool hasGradientBackground;
  final List<Color>? gradientColors;
  final EdgeInsetsGeometry? padding;

  const ResponsiveScreenWrapper({
    super.key,
    required this.child,
    this.hasGradientBackground = false,
    this.gradientColors,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    Widget content = SafeArea(
      child: SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: MediaQuery.of(context).size.height -
                MediaQuery.of(context).padding.top -
                MediaQuery.of(context).padding.bottom,
          ),
          child: Padding(
            padding: padding ?? EdgeInsets.zero,
            child: child,
          ),
        ),
      ),
    );

    if (hasGradientBackground) {
      return GradientBackground(
        colors: gradientColors,
        child: content,
      );
    }

    return content;
  }
}