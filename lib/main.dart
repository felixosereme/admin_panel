import 'package:accuse_express_admin/core/constants/color_constants.dart';
import 'package:accuse_express_admin/core/widgets/auth_wrapper.dart';
import 'package:accuse_express_admin/screens/login/login_screen.dart';
import 'package:accuse_express_admin/service/auth.dart';
import 'package:accuse_express_admin/state/app_state.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MultiProvider(
      providers: [
        ChangeNotifierProvider<AppState>(create: (_) => AppState()),
        ProxyProvider<AppState, AuthService>(
          update: (_, appState, __) => AuthService(appState),
        ),
      ],
      child: MyApp(),
    ));
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Accuse Express - Admin',
      theme: ThemeData.dark().copyWith(
        appBarTheme: AppBarTheme(backgroundColor: bgColor, elevation: 0),
        scaffoldBackgroundColor: bgColor,
        primaryColor: greenColor,
        dialogBackgroundColor: secondaryColor,
        textTheme: GoogleFonts.openSansTextTheme(Theme.of(context).textTheme)
            .apply(bodyColor: Colors.white),
        canvasColor: secondaryColor,
      ),
      home:const AuthWrapper(),
    );
  }
}
