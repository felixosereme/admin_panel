import 'package:accuse_express_admin/screens/user/components/activity_charts.dart';
import 'package:accuse_express_admin/screens/user/components/logs_section.dart';
import 'package:accuse_express_admin/screens/user/components/stats_row.dart';
import 'package:accuse_express_admin/screens/user/components/user_profile_header.dart';
import 'package:flutter/material.dart';

class UserDetailsPage extends StatelessWidget {
  const UserDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          UserProfileHeader(),
          SizedBox(height: 24),

          UserStatsRow(),
          SizedBox(height: 24),

          UserActivityChart(),
          SizedBox(height: 24),

          UserLogsSection(),
          SizedBox(height: 24),

         // UserPermissionsSection(),
        ],
      ),
    );
  }
}
