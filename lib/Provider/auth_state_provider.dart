import 'package:flutire/Riverpod/app_state.dart';
import 'package:flutire/Riverpod/auth_state.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

final authStateProvider = StateNotifierProvider<AuthState, AppState>(
  (ref) => AuthState(),
);
