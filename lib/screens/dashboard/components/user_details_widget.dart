import 'package:accuse_express_admin/core/constants/color_constants.dart';
import 'package:accuse_express_admin/screens/dashboard/components/calendart_widget.dart';
import 'package:accuse_express_admin/screens/dashboard/components/charts.dart';
import 'package:accuse_express_admin/screens/dashboard/components/user_details_mini_card.dart';
import 'package:flutter/material.dart';

class UserDetailsWidget extends StatelessWidget {
  const UserDetailsWidget({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(defaultPadding),
      decoration: BoxDecoration(
        color: secondaryColor,
        borderRadius: const BorderRadius.all(Radius.circular(10)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CalendarWidget(),
          Text(
            "App status",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: defaultPadding),
          Chart(),
          UserDetailsMiniCard(
            color: Color(0xff0293ee),
            title: "Database",
            amountOfFiles: "%28.3",
            numberOfIncrease: 100,
          ),
          UserDetailsMiniCard(
            color: Color(0xfff8b250),
            title: "Auth",
            amountOfFiles: "%16.7",
            numberOfIncrease: 100,
          ),
          UserDetailsMiniCard(
            color: Color(0xff845bef),
            title: "Storage",
            amountOfFiles: "%22.4",
            numberOfIncrease: 100,
          ),
          UserDetailsMiniCard(
            color: Color(0xff13d38e),
            title: "Functions",
            amountOfFiles: "%2.3",
            numberOfIncrease: 100,
          ),
        ],
      ),
    );
  }
}
