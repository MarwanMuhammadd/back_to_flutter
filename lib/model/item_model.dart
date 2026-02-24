import 'package:flutter/material.dart';

class ItemModel {
  String title;
  VoidCallback onPressed;
  ItemModel({required this.onPressed, required this.title});
}

List<ItemModel> answerForQuestions = [
  ItemModel(
    onPressed: () => debugPrint('your choice is football'),
    title: "football",
  ),
  ItemModel(
    onPressed: () => debugPrint('your choice is football'),
    title: "football",
  ),
  ItemModel(
    onPressed: () => debugPrint('your choice is football'),
    title: "football",
  ),
  ItemModel(
    onPressed: () => debugPrint('your choice is football'),
    title: "football",
  ),
  ItemModel(
    onPressed: () => debugPrint('your choice is football'),
    title: "football",
  ),
];
