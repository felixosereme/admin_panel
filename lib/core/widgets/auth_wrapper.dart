import 'package:accuse_express_admin/screens/home/home_screen.dart';
import 'package:accuse_express_admin/screens/login/login_screen.dart';
import 'package:accuse_express_admin/state/app_state.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    if (state.authenticated) {
      return HomeScreen();
    }else{
    return const AdminLoginPage();
    }
  }
}
