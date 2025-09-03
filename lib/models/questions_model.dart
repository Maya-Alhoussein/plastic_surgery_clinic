import 'package:flutter/cupertino.dart';

class QuestionModel {
  final int id;
  final String content;
  final TextEditingController? answerController;

  QuestionModel({required this.id, required this.content, this.answerController});

  factory QuestionModel.fromJson(Map<String, dynamic> json) => QuestionModel(
    id: json['id'],
    content: json['content'],
    answerController: TextEditingController()
  );
}