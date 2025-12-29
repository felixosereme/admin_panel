import 'package:accuse_express_admin/responsive.dart';
import 'package:accuse_express_admin/screens/dashboard/dashboard_screen.dart';
import 'package:accuse_express_admin/screens/help_desk/help_desk_page.dart';
import 'package:accuse_express_admin/screens/posts/posts_page.dart';
import 'package:accuse_express_admin/screens/settings/admin_settings_page.dart';
import 'package:accuse_express_admin/screens/tools/admin_tools_page.dart';
import 'package:accuse_express_admin/screens/user/user_screen.dart';
import 'package:accuse_express_admin/state/app_state.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'components/side_menu.dart';

class HomeScreen extends StatefulWidget{
  @override
  State<HomeScreen> createState()=>HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {

  Widget _getPage(int index) {

    switch (index) {
      case 0:
        return DashboardScreen();
      case 1:
        return UsersPage();
      case 2:
        return PostsPage();
      case 3:
        return HelpDeskPage();
      case 4:
        return Container(
          child: Center(child: Text('Coming Soon', style: TextStyle(color: Colors.white,))),
        );
      case 5:
        return AdminToolsPage();
      default:
        return AdminSettingsPage();
    }

  }

  @override
  Widget build(BuildContext context) {

    final state = context.watch<AppState>();

    return Scaffold(

      drawer: SideMenu(),
      body: SafeArea(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // We want this side menu only for large screen
            if (Responsive.isDesktop(context))
              Expanded(
                // default flex = 1
                // and it takes 1/6 part of the screen
                child: SideMenu(),
              ),
            Expanded(
              // It takes 5/6 part of the screen
              flex: 5,
              child: _getPage(state.pageIndex),
            ),
          ],
        ),
      ),
    );

  }
}
