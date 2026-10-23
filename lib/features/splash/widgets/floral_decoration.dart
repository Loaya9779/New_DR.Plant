import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';

class FloralDecoration extends StatelessWidget {
  final Animation<double> animation;

  const FloralDecoration({
    super.key,
    required this.animation,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        return Transform.rotate(
          angle: animation.value * 2 * math.pi,
          child: child,
        );
      },
      child: SizedBox(
        width: AppDimensions.splashDecorationSize,
        height: AppDimensions.splashDecorationSize,
        child: Stack(
          children: const [
            _DecorationItem(
              top: 15,
              left: 145,
              icon: Icons.local_florist,
              size: AppDimensions.flowerSizeLarge - 4,
              color: AppColors.leaf,
            ),
            _DecorationItem(
              top: 65,
              right: 12,
              icon: Icons.eco,
              size: AppDimensions.flowerSizeLarge,
              color: AppColors.primary,
            ),
            _DecorationItem(
              bottom: 65,
              right: 12,
              icon: Icons.local_florist,
              size: AppDimensions.flowerSizeMedium - 2,
              color: AppColors.leafLight,
            ),
            _DecorationItem(
              bottom: 15,
              left: 145,
              icon: Icons.eco,
              size: AppDimensions.flowerSizeLarge - 2,
              color: AppColors.leafDark,
            ),
            _DecorationItem(
              bottom: 65,
              left: 12,
              icon: Icons.local_florist,
              size: AppDimensions.flowerSizeMedium,
              color: AppColors.leaf,
            ),
            _DecorationItem(
              top: 65,
              left: 12,
              icon: Icons.eco,
              size: AppDimensions.flowerSizeLarge,
              color: AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }
}

class _DecorationItem extends StatelessWidget {
  final double? top;
  final double? bottom;
  final double? left;
  final double? right;
  final IconData icon;
  final double size;
  final Color color;

  const _DecorationItem({
    this.top,
    this.bottom,
    this.left,
    this.right,
    required this.icon,
    required this.size,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
      child: Icon(
        icon,
        size: size,
        color: color,
      ),
    );
  }
}