import 'package:back_to_flutter/model/item_model.dart';
import 'package:back_to_flutter/model/questions_item_model.dart';
import 'package:back_to_flutter/widget/items.dart';
import 'package:back_to_flutter/widget/question_item.dart';
import 'package:flutter/material.dart';

class QuestionsAvailable extends StatefulWidget {
  final VoidCallback onPressedChange;
  final QuestionsItemModel questionsItem;
  //   ItemModel answer;
  // final VoidCallback changeSetState;
  QuestionsAvailable({
    super.key,
    required this.questionsItem,
    required this.onPressedChange,
    // required this.answer,
    // required this.changeSetState
  });

  @override
  State<QuestionsAvailable> createState() => _QuestionsAvailableState();
}

class _QuestionsAvailableState extends State<QuestionsAvailable> {
  int selectedAnswerIndex = -1;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            QuestionItem(questionsItem: widget.questionsItem),
            SizedBox(height: 40),
            Column(
              children: List.generate(
                widget.questionsItem.availableAnswer.length,
                (index) => Item(
                  answer: widget.questionsItem.availableAnswer[index],
                  isAnswerChosen: selectedAnswerIndex == index,
                  changeSetState: () {
                    setState(() {
                      selectedAnswerIndex = index;
                    });
                  },
                ),
              ),
            ),
            Spacer(),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: selectedAnswerIndex == -1
                    ? null
                    : () {
                        widget.onPressedChange();
                        // reset selection for next question
                        setState(() {
                          selectedAnswerIndex = -1;
                        });
                      },
                child: Text('Next'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
