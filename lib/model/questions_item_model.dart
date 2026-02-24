import 'package:back_to_flutter/model/item_model.dart';
import 'package:flutter/material.dart';

class QuestionsItemModel {
  String title;
  List<ItemModel> availableAnswer;
  QuestionsItemModel({required this.title, required this.availableAnswer});
}

List<QuestionsItemModel> questions = [
  QuestionsItemModel(
    title: "what's your favorite sport",
    availableAnswer: [
      ItemModel(
        onPressed: () => debugPrint('your choice is football'),
        title: "football",
      ),
      ItemModel(
        onPressed: () => debugPrint('your choice is volleyball'),
        title: "volleyball",
      ),
      ItemModel(
        onPressed: () => debugPrint('your choice is tennis'),
        title: "tennis",
      ),
      ItemModel(
        onPressed: () => debugPrint('your choice is handball'),
        title: "handball",
      ),
      ItemModel(
        onPressed: () => debugPrint('your choice is basketball'),
        title: "basketball",
      ),
    ],
  ),
  QuestionsItemModel(
    title: "what's your favorite animal",
    availableAnswer: [
      ItemModel(
        onPressed: () => debugPrint('your choice is lion'),
        title: "lion",
      ),
      ItemModel(
        onPressed: () => debugPrint('your choice is tiger'),
        title: "tiger",
      ),
      ItemModel(
        onPressed: () => debugPrint('your choice is elephant'),
        title: "elephant",
      ),
      ItemModel(
        onPressed: () => debugPrint('your choice is monkey'),
        title: "monkey",
      ),
      ItemModel(
        onPressed: () => debugPrint('your choice is chicken'),
        title: "chicken",
      ),
    ],
  ),
  QuestionsItemModel(
    title: "what's your favorite bird",
    availableAnswer: [
      ItemModel(
        onPressed: () => debugPrint('your choice is pigeon'),
        title: "pigeon",
      ),
      ItemModel(
        onPressed: () => debugPrint('your choice is falcon'),
        title: "falcon",
      ),
      ItemModel(
        onPressed: () => debugPrint('your choice is owl'),
        title: "owl",
      ),
      ItemModel(
        onPressed: () => debugPrint('your choice is sparrow'),
        title: "sparrow",
      ),
      ItemModel(
        onPressed: () => debugPrint('your choice is noras'),
        title: "noras",
      ),
    ],
  ),
  QuestionsItemModel(
    title: "what's your favorite color",
    availableAnswer: [
      ItemModel(
        onPressed: () => debugPrint('your choice is grey'),
        title: "grey",
      ),
      ItemModel(
        onPressed: () => debugPrint('your choice is red'),
        title: "red",
      ),
      ItemModel(
        onPressed: () => debugPrint('your choice is blue'),
        title: "blue",
      ),
      ItemModel(
        onPressed: () => debugPrint('your choice is black'),
        title: "black",
      ),
      ItemModel(
        onPressed: () => debugPrint('your choice is pink'),
        title: "pink",
      ),
    ],
  ),
  QuestionsItemModel(
    title: "what's your favorite food",
    availableAnswer: [
      ItemModel(
        onPressed: () => debugPrint('your choice is molokhia'),
        title: "molokhia",
      ),
      ItemModel(
        onPressed: () => debugPrint('your choice is rice'),
        title: "rice",
      ),
      ItemModel(
        onPressed: () => debugPrint('your choice is potato'),
        title: "potato",
      ),
      ItemModel(
        onPressed: () => debugPrint('your choice is shrimp'),
        title: "shrimp",
      ),
      ItemModel(
        onPressed: () => debugPrint('your choice is eggs'),
        title: "eggs",
      ),
    ],
  ),
];
