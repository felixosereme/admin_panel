import 'package:flutter/material.dart';
import 'package:accuse_express_admin/screens/login/login_screen.dart';
import 'package:accuse_express_admin/screens/home/home_screen.dart';

class Routes {
  Routes._();

  //static variables
  static const String login = '/login';
  static const String home = '/home';

  static final routes = <String, WidgetBuilder>{
    // splash: (BuildContext context) => SplashScreen(),
    login: (BuildContext context) => AdminLoginPage(
        ),
    home: (BuildContext context) => HomeScreen(),
  };
}

Route<dynamic> onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case "/":
      return MaterialPageRoute(builder: (BuildContext context) {
        return HomeScreen();
      });
    default:
      return MaterialPageRoute(builder: (BuildContext context) {
        return AdminLoginPage();
      });
  }
}
