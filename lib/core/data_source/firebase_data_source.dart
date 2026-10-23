import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseDataSource {
  final FirebaseAuth firebase = FirebaseAuth.instance;
  final FirebaseFirestore storage = FirebaseFirestore.instance;

  Future<void> signOut() async {
    await firebase.signOut();
  }

  Future<void> signIn(String email, String password) async {
    await firebase.signInWithEmailAndPassword(email: email, password: password);
  }

  Future<void> signUp(String name, String email, String password) async {
    final credential = await firebase.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = credential.user;

    if (user == null) {
      throw Exception('Failed to create user');
    }

    await storage.collection('users').doc(user.uid).set({
      'uid': user.uid,
      'name': name.trim(),
      'email': email.trim(),
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> resetPassword(String email) async {
    await firebase.sendPasswordResetEmail(email: email.trim());
  }
}
