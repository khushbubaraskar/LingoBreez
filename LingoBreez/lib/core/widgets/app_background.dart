import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Full-screen gradient backdrop ("breeze" wash) with two soft blurred
/// color blobs. Kept as a single isolated widget so pages stay declarative
/// and the decorative layer never leaks layout logic into page files.
class AppBackground extends StatelessWidget {
  final Widget child;

  const AppBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: AppColors.heroGradient,
            ),
          ),
        ),
        Positioned(
          top: -60,
          right: -40,
          child: _Blob(color: AppColors.breeze.withOpacity(0.18), size: 220),
        ),
        Positioned(
          bottom: 40,
          left: -60,
          child: _Blob(color: AppColors.sun.withOpacity(0.22), size: 180),
        ),
        child,
      ],
    );
  }
}

class _Blob extends StatelessWidget {
  final Color color;
  final double size;

  const _Blob({required this.color, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
    );
  }
}
