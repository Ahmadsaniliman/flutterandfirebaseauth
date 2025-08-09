import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutire/Riverpod/app_state.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'dart:developer' as devlog show log;

class AuthState extends StateNotifier<AppState> {
  AuthState() : super(AppState());
  final user = FirebaseAuth.instance.currentUser!;

  Future<void> registerUser(String email, String password) async {
    state = state.copywith(isLoading: true, errorMess: null);
    try {
      final userCredential =
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      await FirebaseFirestore.instance
          .collection('users')
          .doc(userCredential.user!.uid)
          .set(
        {
          'name': email.split('@gmail.com'),
          'email': email,
          'password': password,
        },
      );
      state = state.copywith(
        isLoading: false,
        user: userCredential.user,
      );
      devlog.log(
        userCredential.toString(),
      );
    } on FirebaseAuthException catch (e) {
      state = state.copywith(
        isLoading: false,
        errorMess: e.message,
      );
    }
  }

  Future<void> login(String email, String password) async {
    state = state.copywith(isLoading: true, errorMess: null);
    try {
      final userCredentials =
          await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );
      state = state.copywith(
        isLoading: false,
        user: userCredentials.user,
      );
      devlog.log(
        userCredentials.toString(),
      );
    } on FirebaseAuthException catch (e) {
      state = state.copywith(
        isLoading: false,
        errorMess: e.message,
      );
    }
  }

  Future<void> logout() async {
    state = state.copywith(
      isLoading: true,
    );
    await FirebaseAuth.instance.signOut();
    state = state.copywith(
      isLoading: false,
      user: null,
    );
  }

  Future<void> logInWithGoogle() async {
    final GoogleSignIn googleSignIn = GoogleSignIn(
      scopes: [
        'email',
      ],
    );

    final signInAccount = await googleSignIn.signIn();
    if (signInAccount == null) {
      state = state.copywith(isLoading: false);
    }

    final googleAuth = await signInAccount!.authentication;
    final authCredentials = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    try {
      await FirebaseAuth.instance.signInWithCredential(authCredentials);
    } on SocketException catch (_) {
      state = state.copywith(isLoading: false);
    } catch (_) {
      state = state.copywith(isLoading: false);
    }
  }
}
