import 'package:dr_plant/core/constants/app_dimensions.dart';
import 'package:dr_plant/core/validator/validation.dart';
import 'package:dr_plant/features/auth/cubit/auth_cubit.dart';
import 'package:dr_plant/features/auth/cubit/auth_states.dart';
import 'package:dr_plant/features/auth/presentation/widgets/custom_submit_button.dart';
import 'package:dr_plant/features/auth/presentation/widgets/custom_textform_feild.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is LoginSuccess) {
          Navigator.pushReplacementNamed(context, '/home');
        } else if (state is AuthError) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomTextFormField(
              labelText: 'Email',
              controller: emailController,
              prefixIcon: Icons.email_outlined,
              validator: Validators.email,
            ),
            const SizedBox(height: AppDimensions.spaceMD),
            CustomTextFormField(
              labelText: 'Password',
              controller: passwordController,
              prefixIcon: Icons.lock_outline,
              validator: Validators.password,
              obscureText: true,
            ),
            const SizedBox(height: AppDimensions.spaceLG),
            SizedBox(
              width: double.infinity,
              child: CustomSubmitButton(
                title: 'Login',
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    context.read<AuthCubit>().login(
                      email: emailController.text.trim(),
                      password: passwordController.text,
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
