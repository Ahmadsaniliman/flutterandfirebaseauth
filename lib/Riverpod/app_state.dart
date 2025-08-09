import 'package:firebase_auth/firebase_auth.dart';

class AppState {
  final User? user;
  final bool isLoading;
  final String? errorMess;

  AppState({
    this.user,
    this.isLoading = false,
    this.errorMess,
  });

  AppState copywith({bool? isLoading, String? errorMess, User? user}) {
    return AppState(
      user: user ?? this.user,
      isLoading: isLoading ?? this.isLoading,
      errorMess: errorMess ?? this.errorMess,
    );
  }
}
