import 'package:flutter/material.dart';
import 'package:dr_plant/core/constants/app_constants.dart';
import 'package:dr_plant/core/constants/app_dimensions.dart';
import 'package:dr_plant/core/services/session_service.dart';

import 'widgets/splash_logo.dart';
import 'widgets/floral_decoration.dart';
import 'widgets/floating_flower.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: AppConstants.splashAnimationDuration,
    )..repeat();

    _checkSession();
  }

  Future<void> _checkSession() async {
    await Future.delayed(AppConstants.splashAnimationDuration);

    final onboardingDone = await SessionService.isOnboardingCompleted();

    final isLoggedIn = await SessionService.isLoggedIn();

    if (!mounted) return;

    if (!onboardingDone) {
      Navigator.pushReplacementNamed(context, '/onboarding');
    } else {
      Navigator.pushReplacementNamed(context, isLoggedIn ? '/home' : '/auth');
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SizedBox(
          width: AppDimensions.splashContainerSize,
          height: AppDimensions.splashContainerSize,
          child: Stack(
            alignment: Alignment.center,
            clipBehavior: Clip.none,
            children: [
              FloralDecoration(animation: _controller),
              const SplashLogo(),
              FloatingFlower(
                animation: _controller,
                top: 20,
                left: 70,
                phase: 0,
              ),
              FloatingFlower(
                animation: _controller,
                bottom: 25,
                right: 65,
                phase: 0.5,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
