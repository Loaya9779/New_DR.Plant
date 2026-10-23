import 'package:dr_plant/core/constants/app_dimensions.dart';
import 'package:dr_plant/core/validator/validation.dart';
import 'package:dr_plant/features/auth/cubit/auth_cubit.dart';
import 'package:dr_plant/features/auth/cubit/auth_states.dart';
import 'package:dr_plant/features/auth/presentation/widgets/custom_submit_button.dart';
import 'package:dr_plant/features/auth/presentation/widgets/custom_textform_feild.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegisterForm extends StatefulWidget {
  const RegisterForm({super.key});

  @override
  State<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends State<RegisterForm> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is RegisterSuccess) {
          Navigator.pushReplacementNamed(context, '/auth');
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
              labelText: 'Name',
              prefixIcon: Icons.person,
              controller: nameController,
              validator: Validators.name,
            ),
            SizedBox(height: AppDimensions.spaceMD),
            CustomTextFormField(
              labelText: 'Email',
              prefixIcon: Icons.email_outlined,
              controller: emailController,
              validator: Validators.email,
            ),
            SizedBox(height: AppDimensions.spaceMD),
            CustomTextFormField(
              labelText: 'Password',
              controller: passwordController,
              prefixIcon: Icons.lock_outline,
              validator: Validators.password,
              obscureText: true,
            ),
            SizedBox(height: AppDimensions.spaceMD),
            CustomTextFormField(
              labelText: 'Confirm Password',
              prefixIcon: Icons.lock_outline,
              controller: confirmPasswordController,
              validator: (value) =>
                  Validators.confirmPassword(value, passwordController.text),
              obscureText: true,
            ),
            SizedBox(height: AppDimensions.spaceLG),
            SizedBox(
              width: double.infinity,
              child: CustomSubmitButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    context.read<AuthCubit>().register(
                      nameController.text.trim(),
                      emailController.text.trim(),
                      passwordController.text,
                    );
                  }
                },
                title: 'Register',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
