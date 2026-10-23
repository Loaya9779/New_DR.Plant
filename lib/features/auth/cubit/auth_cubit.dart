import 'package:dr_plant/core/data_source/firebase_data_source.dart';
import 'package:dr_plant/core/errors/auth_error_handler.dart';
import 'package:dr_plant/core/services/session_service.dart';
import 'package:dr_plant/features/auth/cubit/auth_states.dart';
import 'package:dr_plant/features/auth/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());

  final FirebaseDataSource firebasedataSource = FirebaseDataSource();

  Future<void> login({required String email, required String password}) async {
    emit(AuthLoading());

    try {
      await firebasedataSource.signIn(email, password);

      final user = FirebaseAuth.instance.currentUser;

      if (user == null) {
        emit(AuthError(message: 'User not found'));
        return;
      }

      await SessionService.saveLoginSession();

      final saved = await SessionService.isLoggedIn();
      print('LOGIN SESSION SAVED: $saved');

      emit(
        LoginSuccess(
          userModel: UserModel(
            name: user.displayName ?? '',
            email: user.email ?? email,
            password: '',
          ),
        ),
      );
    } on FirebaseAuthException catch (e) {
      emit(AuthError(message: AuthErrorHandler.handle(e)));
    } catch (e) {
      emit(AuthError(message: 'Something went wrong'));
    }
  }

  Future<void> register(String name, String email, String password) async {
    emit(AuthLoading());

    try {
      await firebasedataSource.signUp(name, email, password);
      emit(RegisterSuccess());
    } on FirebaseAuthException catch (e) {
      emit(AuthError(message: AuthErrorHandler.handle(e)));
    } catch (e) {
      emit(AuthError(message: 'Something went wrong'));
    }
  }

  Future<void> signOut() async {
    try {
      await firebasedataSource.signOut();
      await SessionService.clearLoginSession();
      emit(AuthInitial());
    } on FirebaseAuthException catch (e) {
      emit(AuthError(message: AuthErrorHandler.handle(e)));
    } catch (e) {
      emit(AuthError(message: 'Something went wrong'));
    }
  }

  Future<void> resetPassword(String email) async {
    emit(AuthLoading());

    try {
      await firebasedataSource.resetPassword(email);
      emit(ResetPassword());
    } on FirebaseAuthException catch (e) {
      emit(AuthError(message: AuthErrorHandler.handle(e)));
    } catch (e) {
      emit(AuthError(message: 'Something went wrong'));
    }
  }
}
