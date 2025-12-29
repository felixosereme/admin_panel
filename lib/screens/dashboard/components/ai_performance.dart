import 'package:flutter/material.dart';

class AiPerformancePanel extends StatelessWidget {
  const AiPerformancePanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Talyon's Performance",
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 16),

        // METRIC CARD
        _MetricCard(
          title: "Real-time Inferences",
          value: "128 / min",
          trend: "+12%",
          color: Colors.blue,
        ),
        const SizedBox(height: 16),

        // --- REPLACED PLACEHOLDER WITH REAL FAKE CHART ---
        const SizedBox(height: 300, child: _AiPerformanceChart()),
        // --------------------------------------------------

        const SizedBox(height: 24),

        /*Text(
          "Recent AI Logs",
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 12),

        _LogTile(
          timestamp: "15:22",
          type: "Inference",
          detail: "User generated dress → image refined successfully",
          statusColor: Colors.green,
        ),
        _LogTile(
          timestamp: "15:26",
          type: "Error",
          detail: "Sketch-to-image model timeout (4500 ms)",
          statusColor: Colors.red,
        ),
        _LogTile(
          timestamp: "15:31",
          type: "Moderation",
          detail: "Flagged user content → auto reviewed",
          statusColor: Colors.orange,
        ),
        _LogTile(
          timestamp: "15:40",
          type: "Inference",
          detail: "AI suggestion generated for new design pattern",
          statusColor: Colors.green,
        ),*/
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  final String title;
  final String value;
  final String trend;
  final Color color;

  const _MetricCard({
    required this.title,
    required this.value,
    required this.trend,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.blueGrey.shade900,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 6,
            backgroundColor: color,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(color: Colors.white70),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 12),
          Text(
            trend,
            style: const TextStyle(color: Colors.greenAccent),
          ),
        ],
      ),
    );
  }
}

class _LogTile extends StatelessWidget {
  final String timestamp;
  final String type;
  final String detail;
  final Color statusColor;

  const _LogTile({
    required this.timestamp,
    required this.type,
    required this.detail,
    required this.statusColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blueGrey.shade800,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 8,
            height: 8,
            margin: const EdgeInsets.only(top: 6),
            decoration: BoxDecoration(
              color: statusColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "$timestamp • $type",
                  style: const TextStyle(
                    color: Colors.white70,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  detail,
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ===================================================================================
//               NEW AI PERFORMANCE CHART (REPLACES THE PLACEHOLDER)
// ===================================================================================

class _AiPerformanceChart extends StatelessWidget {
  const _AiPerformanceChart({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.blueGrey.shade900,
        borderRadius: BorderRadius.circular(12),
      ),
      child: CustomPaint(
        painter: _FakeLineChartPainter(),
        child: Container(),
      ),
    );
  }
}

class _FakeLineChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paintGrid = Paint()
      ..color = Colors.white12
      ..strokeWidth = 1;

    final paintLine = Paint()
      ..color = Colors.lightBlueAccent
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final paintDots = Paint()
      ..color = Colors.lightBlueAccent
      ..style = PaintingStyle.fill;

    // Grid lines
    final gridCount = 5;
    for (var i = 1; i < gridCount; i++) {
      final dy = size.height * (i / gridCount);
      canvas.drawLine(Offset(0, dy), Offset(size.width, dy), paintGrid);
    }

    // Fake chart points
    final points = [
      Offset(0, size.height * 0.7),
      Offset(size.width * 0.2, size.height * 0.55),
      Offset(size.width * 0.35, size.height * 0.62),
      Offset(size.width * 0.55, size.height * 0.35),
      Offset(size.width * 0.75, size.height * 0.45),
      Offset(size.width, size.height * 0.28),
    ];

    // Connect points
    final path = Path()..moveTo(points.first.dx, points.first.dy);
    for (int i = 1; i < points.length; i++) {
      path.lineTo(points[i].dx, points[i].dy);
    }
    canvas.drawPath(path, paintLine);

    // Dots
    for (var p in points) {
      canvas.drawCircle(p, 4, paintDots);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
