import 'package:accuse_express_admin/core/constants/color_constants.dart';
import 'package:accuse_express_admin/core/widgets/analytics_map.dart';
import 'package:accuse_express_admin/screens/user/components/performance_metrics.dart';
import 'package:accuse_express_admin/screens/user/components/active_users.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class UsersPage extends StatelessWidget {
  const UsersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        return SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                "Users",
                style: Theme.of(context).textTheme.titleLarge,
              ),
              SizedBox(
                height: 30,
              ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                          Expanded(
                            child: _MiniStat(
                              label: "Total Users",
                              value: "3,400",
                              icon: Icons.people,
                            ),
                          ),
                          SizedBox(width: 12),
                         Expanded(
                           child: _MiniStat(
                                label: "Sign-ins",
                                value: "428",
                                icon: Icons.login,
                              ),
                         ),
                         SizedBox(width: 12),
                            Expanded(
                              child: _MiniStat(
                                label: "Interactions",
                                value: "2,142",
                                icon: Icons.touch_app,
                              ),
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: _MiniStat(
                                label: "Active Sessions",
                                value: "89",
                                icon: Icons.monitor_heart,
                              ),
                            ),
                        ],
                      ),
          
                const SizedBox(height: 30),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 5,
                      child: AnalyticsMap()),
                      SizedBox(width: defaultPadding),
                    Expanded(
                      flex: 2,
                      child: ActiveUsers(),
                    )
                  ],
                ),
          
                const SizedBox(height: 20),
          
                SizedBox(
                  height: 350,
                  child: PerformanceLineChart(
                    performanceData: [
                      FlSpot(0, 45),
                      FlSpot(1, 52),
                      FlSpot(2, 48),
                      FlSpot(3, 65),
                      FlSpot(4, 70),
                      FlSpot(5, 68),
                      FlSpot(6, 75),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _MiniStat extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _MiniStat({
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
        height: 120,
        decoration: BoxDecoration(
        color: secondaryColor,
        borderRadius: BorderRadius.circular(10),
      ),
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 22),
            const Spacer(),
            Text(label),
            Text(
              value,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ],
      ),
    );
  }
}
