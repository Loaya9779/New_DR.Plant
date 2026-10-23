
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dr_plant/features/home/logic/home_header_cubit/home_header_states.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeHeaderCubit extends Cubit<HomeHeaderState> {
  HomeHeaderCubit() : super(HomeHeaderInitial());

  Future<void> loadName() async {
    emit(HomeHeaderLoading());

    try {
      final user = FirebaseAuth.instance.currentUser;

      if (user == null) {
        emit(HomeHeaderError('User not found'));
        return;
      }

      final prefs = await SharedPreferences.getInstance();
      final cacheKey = 'user_name_${user.uid}';
      final cachedName = prefs.getString(cacheKey);

      if (cachedName != null && cachedName.isNotEmpty) {
        emit(HomeHeaderSuccess(cachedName));
      }

      try {
        final document = await FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .get();

        final data = document.data();
        final name = data?['name']?.toString().trim() ?? '';

        if (name.isNotEmpty) {
          await prefs.setString(cacheKey, name);
          emit(HomeHeaderSuccess(name));
        } else if (cachedName == null || cachedName.isEmpty) {
          emit(HomeHeaderError('User name not found'));
        }
      } catch (_) {
        if (cachedName == null || cachedName.isEmpty) {
          emit(HomeHeaderError('Could not load user name'));
        }
      }
    } catch (_) {
      emit(HomeHeaderError('Something went wrong'));
    }
  }
}
