import 'package:flutter/material.dart';

class PostRow extends StatelessWidget {
  final int index;

  const PostRow({required this.index});

  @override
  Widget build(BuildContext context) {
    final status = index % 3 == 0
        ? "Reported"
        : index % 2 == 0
            ? "Draft"
            : "Published";

    final statusColor = status == "Published"
        ? Colors.green
        : status == "Draft"
            ? Colors.orange
            : Colors.red;

    return Row(
      children: [
        const Icon(Icons.article_outlined),

        const SizedBox(width: 16),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Post title #$index",
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),
              Text(
                "by User$index • 2 days ago",
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),

        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: statusColor.withOpacity(0.15),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            status,
            style: TextStyle(
              color: statusColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),

        const SizedBox(width: 16),

        PopupMenuButton<String>(
          itemBuilder: (_) => const [
            PopupMenuItem(value: "view", child: Text("View")),
            PopupMenuItem(value: "edit", child: Text("Edit")),
            PopupMenuItem(value: "delete", child: Text("Delete")),
          ],
        ),
      ],
    );
  }
}
