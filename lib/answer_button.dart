import 'package:flutter/material.dart';

class AnswerButton extends StatelessWidget {
  const AnswerButton( {super.key, required this.answerText, required this.onPressed});

  final String answerText;
  final void Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: Colors.greenAccent,
        padding: EdgeInsets.all(20)
      ),
     onPressed: onPressed,
     child: Text(answerText,
     textAlign: TextAlign.center,));
  }
}
