import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';

class FloatingFlower extends StatelessWidget {
  final Animation<double> animation;
  final double? top;
  final double? bottom;
  final double? left;
  final double? right;
  final double phase;

  const FloatingFlower({
    super.key,
    required this.animation,
    this.top,
    this.bottom,
    this.left,
    this.right,
    required this.phase,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
      child: AnimatedBuilder(
        animation: animation,
        builder: (context, child) {
          final value = (animation.value + phase) * 2 * math.pi;

          return Transform.translate(
            offset: Offset(
              math.sin(value) * AppDimensions.flowerMovementX,
              math.cos(value) * AppDimensions.flowerMovementY,
            ),
            child: Opacity(
              opacity: 0.5 + 0.5 * (0.5 + 0.5 * math.sin(value)),
              child: child,
            ),
          );
        },
        child: const Icon(
          Icons.local_florist,
          color: AppColors.leafLight,
          size: AppDimensions.flowerSizeSmall,
        ),
      ),
    );
  }
}