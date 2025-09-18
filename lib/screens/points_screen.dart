import 'package:flutter/material.dart';
import 'package:learn_mate/services/gamification_service.dart';

class PointsScreen extends StatefulWidget {
  const PointsScreen({super.key});

  @override
  State<PointsScreen> createState() => _PointsScreenState();
}

class _PointsScreenState extends State<PointsScreen> {
  int _points = 0;

  @override
  void initState() {
    super.initState();
    _loadPoints();
  }

  Future<void> _loadPoints() async {
    final p = await GamificationService.getPoints();
    setState(() {
      _points = p;
    });
  }

  Future<void> _resetPoints() async {
    await GamificationService.resetPoints();
    await _loadPoints();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Points reset successfully")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Points")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.star, size: 80, color: Colors.amber),
            const SizedBox(height: 20),
            Text(
              "Total Points",
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 10),
            Text(
              "$_points",
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: _resetPoints,
              icon: const Icon(Icons.refresh),
              label: const Text("Reset Points"),
            ),
          ],
        ),
      ),
    );
  }
}
