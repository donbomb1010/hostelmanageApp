import 'dart:ui';
import 'package:flutter/material.dart';

class GlassBackground extends StatelessWidget {
  final Widget child;
  final VoidCallback? onTap; // Optional: If you want it clickable
  final double borderRadius;
  final EdgeInsetsGeometry padding;

  const GlassBackground({
    super.key,
    required this.child,
    this.onTap,
    this.borderRadius = 30.0, // Default corner radius
    this.padding = const EdgeInsets.symmetric(horizontal: 24, vertical: 10), // Default padding
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: BackdropFilter(
        // 1. The Blur
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            padding: padding,
            decoration: BoxDecoration(
              // 2. Glass Color
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(borderRadius),

              // 3. Thin Border
              border: Border.all(
                color: Colors.white.withOpacity(0.5),
                width: 1.5,
              ),

              // 4. Gradient Shine
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withOpacity(0.3),
                  Colors.white.withOpacity(0.1),
                ],
              ),

              // 5. Soft Shadow
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            // The content inside (Text, Icon, etc.)
            child: child,
          ),
        ),
      ),
    );
  }
}