// ignore_for_file: deprecated_member_use

import 'package:app02/answer_button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'data/questions.dart';

class Questions extends StatefulWidget {
  const Questions(this.onSelectedAnswer, {super.key});

  final void Function(String) onSelectedAnswer;

  @override
  State<Questions> createState() => _QuestionsState();
}

class _QuestionsState extends State<Questions> {
  var caurrentQuestionIndex = 0;
  void answerQuestion(String answer) {
    widget.onSelectedAnswer(answer);
    setState(() {
      caurrentQuestionIndex++;
    });
  }

  @override
  Widget build(BuildContext context) {
    final currenQuestion = question[caurrentQuestionIndex];
    return Container(
      width: double.infinity,
      margin: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            currenQuestion.text,
            style: GoogleFonts.lato(),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 30),
          ...currenQuestion.getShuffledAnswers().map((e) {
            return Container(
              margin: EdgeInsets.all(5),
              child: AnswerButton(
                answerText: e,
                onPressed: () => answerQuestion(e),
              ),
            );
          }),

          // AnswerButton(answerText: currenQuestion.answers[0], onPressed: () {}),
          // SizedBox(height: 30),
          // AnswerButton(answerText: currenQuestion.answers[1], onPressed: () {}),
          // SizedBox(height: 30),
          // AnswerButton(answerText: 'Answer 3 ..', onPressed: () {}),
        ],
      ),
    );
  }
}
