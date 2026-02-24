import 'package:back_to_flutter/model/item_model.dart';
import 'package:flutter/material.dart';

class Item extends StatelessWidget {
  final ItemModel answer;
  final VoidCallback changeSetState;
  final bool isAnswerChosen;
  Item({
    super.key,
    required this.answer,
    required this.changeSetState,
    required this.isAnswerChosen,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SizedBox(
        height: 60,
        width: double.infinity,
        child: InkWell(
          onTap: () {
            answer.onPressed();
            changeSetState();
          },
          child: DecoratedBox(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black),
              color: isAnswerChosen ? Colors.green : Colors.white,
              borderRadius: BorderRadius.circular(7),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Icon(
                    Icons.add,
                    size: 25,
                    color: isAnswerChosen ? Colors.white : Colors.black,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    answer.title,
                    style: Theme.of(context).textTheme.titleMedium!.copyWith(
                      color: isAnswerChosen ? Colors.white : Colors.black,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        // child: ElevatedButton(
        //   style: ElevatedButton.styleFrom(
        //     backgroundColor: Colors.blue,
        //     foregroundColor: Colors.black
        //   ),
        //   onPressed: (){
        //     answer.onPressed();
        //     changeSetState();
        //   },
        //   child: Text(answer.title),
        // ),
      ),
    );
  }
}
