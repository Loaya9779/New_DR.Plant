import 'package:dr_plant/features/auth/models/user_model.dart';

sealed class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class LoginSuccess extends AuthState {
  final UserModel userModel;

  LoginSuccess({required this.userModel});
}

class RegisterSuccess extends AuthState {}

class AuthError extends AuthState {
  final String message;

  AuthError({required this.message});
}

class ResetPassword extends AuthState {}
