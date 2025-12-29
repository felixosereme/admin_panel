import 'package:flutter/material.dart';

class UserStatsRow extends StatelessWidget {
  const UserStatsRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Expanded(
          child: _StatCard(title: "Posts", value: "48"),
        ),
        SizedBox(width: 16),
        Expanded(
          child: _StatCard(title: "Messages", value: "1,203"),
        ),
        SizedBox(width: 16),
        Expanded(
          child: _StatCard(title: "AI Uses", value: "312"),
        ),
        SizedBox(width: 16),
        Expanded(
          child: _StatCard(title: "Reports", value: "2"),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;

  const _StatCard({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.blueGrey.shade900,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.white70)),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontSize: 24,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
