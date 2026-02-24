import 'package:back_to_flutter/model/questions_item_model.dart';
import 'package:flutter/material.dart';

class QuestionItem extends StatelessWidget {
  final QuestionsItemModel questionsItem;
  const QuestionItem({super.key, required this.questionsItem});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Text(
                questionsItem.title,
                style: Theme.of(
                  context,
                ).textTheme.headlineMedium!.copyWith(color: Colors.black87),
              ),
              SizedBox(height: 8),
              Text(
                'Answer and get points',
                style: Theme.of(
                  context,
                ).textTheme.titleMedium!.copyWith(color: Colors.blueGrey),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
