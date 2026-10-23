import 'package:dr_plant/core/constants/app_colors.dart';
import 'package:dr_plant/core/constants/app_dimensions.dart';
import 'package:dr_plant/core/constants/app_text_styles.dart';
import 'package:dr_plant/features/auth/presentation/widgets/custom_button.dart';
import 'package:dr_plant/features/auth/presentation/widgets/login_form.dart';
import 'package:dr_plant/features/auth/presentation/widgets/register_form.dart';
import 'package:flutter/material.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key});

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  bool _isLogin = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppDimensions.screenPadding),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Image.asset(
                    'assets/image/app_logo.png',
                    height: AppDimensions.splashLogoSize * 0.65,
                    width: AppDimensions.splashLogoSize * 0.65,
                  ),
                ),
                const SizedBox(height: AppDimensions.spaceLG),
                Text(
                  _isLogin ? 'Welcome Back!' : 'Join Dr. Plant!',
                  style: AppTextStyles.headline,
                ),
                const SizedBox(height: AppDimensions.spaceXS),
                Text(
                  _isLogin
                      ? 'Sign in to continue protecting your plants.'
                      : 'Create an account and take care of your plants.',
                  style: AppTextStyles.bodySmall,
                ),
                const SizedBox(height: AppDimensions.spaceXL),
                Row(
                  children: [
                    Expanded(
                      child: CustomButton(
                        title: 'Login',
                        isSelected: _isLogin,
                        onPressed: () {
                          setState(() {
                            _isLogin = true;
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: AppDimensions.spaceSM),
                    Expanded(
                      child: CustomButton(
                        title: 'Register',
                        isSelected: !_isLogin,
                        onPressed: () {
                          setState(() {
                            _isLogin = false;
                          });
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppDimensions.spaceLG),
                if (_isLogin) const LoginForm() else const RegisterForm(),
                const SizedBox(height: AppDimensions.spaceMD),
                Center(
                  child: Text(
                    'Dr. Plant • Healthy plants, better future',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.label.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
