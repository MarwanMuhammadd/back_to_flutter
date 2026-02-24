import 'package:flutter/material.dart';
class TotalScorePart extends StatelessWidget {
  final int totalScore;
  final int maxScore;
  final VoidCallback onPressedReset;
   TotalScorePart({super.key, required this.totalScore, required this.maxScore, required this.onPressedReset});

  @override
  Widget build(BuildContext context) {
    final double percent = maxScore == 0 ? 0 : (totalScore / maxScore) * 100.0;
    return Center(
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Icon(Icons.emoji_events, color: Colors.amber, size: 48),
              const SizedBox(height: 12),
              const Text(
                'Congratulations!',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Your score: $totalScore / $maxScore',
                style: const TextStyle(fontSize: 18, color: Colors.black87),
              ),
              const SizedBox(height: 6),
              Text(
                'Percentage: ${percent.toStringAsFixed(0)}%',
                style: const TextStyle(fontSize: 16, color: Colors.blueGrey),
              ),
              const SizedBox(height: 12),
              LinearProgressIndicator(
                value: maxScore == 0 ? 0 : (totalScore / maxScore).clamp(0.0, 1.0),
                minHeight: 8,
                backgroundColor: Colors.grey.shade300,
                color: Colors.deepPurple,
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: onPressedReset,
                icon: const Icon(Icons.refresh),
                label: const Text('Restart'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(160, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}