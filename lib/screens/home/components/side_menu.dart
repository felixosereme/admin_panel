import 'package:accuse_express_admin/core/constants/color_constants.dart';
import 'package:accuse_express_admin/state/app_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class SideMenu extends StatelessWidget {
  const SideMenu({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {

    final state = context.watch<AppState>();
    final index = state.pageIndex;

    return Drawer(
      child: SingleChildScrollView(
        // it enables scrolling
        child: Column(
          children: [
            DrawerHeader(
                child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: defaultPadding * 3,
                ),
                Image.asset(
                  "assets/logo/icon1.png",
                  height: 45,
                ),
                SizedBox(
                  height: defaultPadding,
                ),
                Text("Accuse Express")
              ],
            )),
            DrawerListTile(
              title: "Dashboard",
              svgSrc: "assets/icons/menu_dashbord.svg",
              selected: index == 0,
              press: () {
                state.setPageIndex = 0;
              },
            ),
            DrawerListTile(
              title: "Users",
              svgSrc: "assets/icons/menu_notification.svg",
              selected: index == 1,
              press: () {
                state.setPageIndex = 1;
              },
            ),
            DrawerListTile(
              title: "Posts",
              svgSrc: "assets/icons/menu_tran.svg",
              selected: index == 2,
              press: () {
                state.setPageIndex = 2;
              },
            ),
            DrawerListTile(
              title: "Help Desk",
              svgSrc: "assets/icons/menu_task.svg",
              selected: index == 3,
              press: () {
                state.setPageIndex = 3;
              },
            ),
            DrawerListTile(
              title: "TALYON",
              svgSrc: "assets/icons/menu_doc.svg",
              selected: index == 4,
              press: () {
                state.setPageIndex = 4;
              },
            ),
            DrawerListTile(
              title: "Tools",
              svgSrc: "assets/icons/menu_profile.svg",
              selected: index == 5,
              press: () {
                state.setPageIndex = 5;
              },
            ),
            /*DrawerListTile(
              title: "Settings",
              svgSrc: "assets/icons/menu_setting.svg",
              selected: index == 6,
              press: () {
                state.setPageIndex = 6;
              },
            ),*/
          ],
        ),
      ),
    );
  }
}

class DrawerListTile extends StatelessWidget {
  const DrawerListTile({
    Key? key,
    required this.title,
    required this.svgSrc,
    required this.press,
    required this.selected,
  }) : super(key: key);

  final String title, svgSrc;
  final VoidCallback press;
  final bool selected;

  @override
  Widget build(BuildContext context) {

    final bg = selected ? Colors.white.withOpacity(0.1) : Colors.transparent;
    final color = selected ? Colors.white : Colors.white54;

    return Container(
      
      child: ListTile(
        selected: selected,
        selectedTileColor: bg,
        onTap: press,
        horizontalTitleGap: 0.0,
        leading: SvgPicture.asset(
          svgSrc,
          color: Colors.white54,
          height: 16,
        ),
        title: Text(
          title,
          style: TextStyle(color:color),
        ),
      ),
    );
  }
}
