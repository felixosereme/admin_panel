import 'dart:async';
import 'package:accuse_express_admin/state/app_state.dart';

class AuthService {

  final AppState appState;

  AuthService(this.appState);

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    await Future.delayed(const Duration(seconds: 2));

    final success = email.isNotEmpty && password.isNotEmpty;

    if (success) {
      appState.setAuthenticated = true;
      appState.setBusy = false;
    }

    return success;
  }

  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 200));
    appState.setAuthenticated = false;
    appState.setPageIndex = 0;
  }
}
