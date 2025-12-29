import 'package:flutter/material.dart';

class UserLogsSection extends StatelessWidget {
  const UserLogsSection();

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
        children: const [
          Text(
            "Recent Activity Logs",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 12),
          _LogEntry(
            text: "Uploaded new design sketch",
            time: "Today • 14:21",
          ),
          _LogEntry(
            text: "Generated AI image",
            time: "Today • 13:08",
          ),
          _LogEntry(
            text: "Content flagged by system",
            time: "Yesterday • 19:44",
          ),
          _LogEntry(
            text: "Logged in from new device",
            time: "Yesterday • 08:02",
          ),
        ],
      ),
    );
  }
}

class _LogEntry extends StatelessWidget {
  final String text;
  final String time;

  const _LogEntry({required this.text, required this.time});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          const Icon(Icons.circle, size: 6, color: Colors.white54),
          const SizedBox(width: 10),
          Expanded(
            child: Text(text, style: const TextStyle(color: Colors.white)),
          ),
          Text(time, style: const TextStyle(color: Colors.white54)),
        ],
      ),
    );
  }
}
