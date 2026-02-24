import 'package:back_to_flutter/model/questions_item_model.dart';
import 'package:back_to_flutter/widget/answers_questions.dart';

import 'package:back_to_flutter/widget/questions_available.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int index = 0;
  int totalScore = 0;
  bool showedScore = false;
  @override
  Widget build(BuildContext context) {
    showedScore = index >= questions.length;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          showedScore
              ? 'Results'
              : 'Question ${index + 1}/${questions.length}',
        ),
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (!showedScore) ...[
              // Progress indicator
              LinearProgressIndicator(
                value: (index + 1) / questions.length,
                backgroundColor: Colors.grey.shade300,
                color: Colors.deepPurple,
                minHeight: 8,
              ),
              const SizedBox(height: 16),
            ],
            Expanded(
              child: Center(
                child: !showedScore
                    ? QuestionsAvailable(
                        questionsItem: questions[index],
                        onPressedChange: () {
                          // This will be called only when an answer is selected
                          setState(() {
                            totalScore += 10; // Keep current scoring behavior
                            if (index + 1 < questions.length) {
                              index++;
                            } else {
                              // Move to score screen
                              index = questions.length;
                            }
                          });
                        },
                      )
                    : TotalScorePart(
                        totalScore: totalScore,
                        maxScore: questions.length * 10,
                        onPressedReset: () {
                          setState(() {
                            totalScore = 0;
                            index = 0;
                          });
                        },
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
