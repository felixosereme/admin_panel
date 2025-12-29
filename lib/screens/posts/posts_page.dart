import 'package:accuse_express_admin/core/widgets/analytics_map.dart';
import 'package:accuse_express_admin/screens/posts/components/posts_metrics.dart';
import 'package:accuse_express_admin/screens/posts/components/stats_card.dart';
import 'package:flutter/material.dart';

class PostsPage extends StatelessWidget {
  const PostsPage({super.key});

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
                "Posts",
                style: Theme.of(context).textTheme.titleLarge,
              ),
              SizedBox(
                height: 30,
              ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: MiniStat(
                        label: "Total Posts",
                        value: "1,482",
                        icon: Icons.article,
                        color: Colors.purple,
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: MiniStat(
                        label: "Published",
                        value: "1,102",
                        icon: Icons.check_circle_outline,
                        color: Colors.green,
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: MiniStat(
                        label: "Drafts",
                        value: "248",
                        icon: Icons.edit_note,
                        color: Colors.orange,
                      ),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: MiniStat(
                        label: "Reported",
                        value: "32",
                        icon: Icons.flag_outlined,
                        color: Colors.redAccent,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                AnalyticsMap(),

                const SizedBox(height: 30),
                
                PostTypeBarChart(),
              ],
            ),
          ),
        );
      },
    );
  }
}
