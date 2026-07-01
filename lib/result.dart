// ignore_for_file: unused_local_variable

import 'package:app02/data/questions.dart';
import 'package:flutter/material.dart';

class Result extends StatelessWidget {
  const Result(this.selectedAnswers, this.restart,  {super.key});

  final List<String> selectedAnswers;
  final void Function() restart;

  List<Map<String, Object>> getsummaryData() {
    final List<Map<String, Object>> summary = [];
    for (var i = 0; i < selectedAnswers.length; i++) {
      summary.add({
        'question_index': i,
        'question': question[i].text,
        'correct_answer': question[i].answers[0],
        'user_answer': selectedAnswers[i],
      });
    }
    return summary;
  }

  @override
  Widget build(BuildContext context) {
    final summaryData = getsummaryData();
    int numofCorrectAnswers = summaryData
        .where((element) => element['user_answer'] == element['correct_answer'])
        .length;

    return Container(
      width: double.infinity,
      margin: EdgeInsets.all(20),
      child: SizedBox(
        height: double.infinity,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Your answered $numofCorrectAnswers out of ${question.length} questions',
                style: TextStyle(),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 30),
              ...summaryData.map(
                (e) => Column(
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor:
                              e['correct_answer'] == e['user_answer']
                              ? Colors.green
                              : Colors.red,
                          child: Text(
                            ((e['question_index'] as int) + 1).toString(),
                          ),
                        ),
                        SizedBox(height: 30, width: 15),
                        Column(
                          children: [
                            Text(e['question'].toString()),
                            Text(e['correct_answer'].toString()),
                            Text(e['user_answer'].toString()),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 30),
              TextButton(onPressed: restart, child: Text('Restart Quiz!')),
            ],
          ),
        ),
      ),
    );
  }
}
