import 'package:accuse_express_admin/core/constants/color_constants.dart';
import 'package:flutter/material.dart';

class ActiveUsers extends StatelessWidget {
  const ActiveUsers({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 400.0,
      decoration: BoxDecoration(
        color: secondaryColor,
        borderRadius: BorderRadius.circular(10),
      ),
      padding: EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Text("Active Users", style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 16),

          _ActiveUsersItem(
            color: Colors.blue,
            text: "10 - 100",
          ),
          SizedBox(height: 20),
          _ActiveUsersItem(
            color: Colors.green,
            text: "101 - 200",
          ),
          SizedBox(height: 20),
          _ActiveUsersItem(
            color: Colors.red,
            text: "201 +",
          ),
        ],
      ),
    );
  }
}

class _ActiveUsersItem extends StatelessWidget {
  final Color color;
  final String text;

  const _ActiveUsersItem({
    required this.color,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 30,
          height: 30,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        SizedBox(width: 12),
        Text(
          text,
          style: Theme.of(context).textTheme.bodyMedium
          ),
      ],
    );
  }
}