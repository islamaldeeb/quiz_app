// ignore_for_file: must_be_immutable, non_constant_identifier_names, deprecated_member_use

import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  Home(this.switchScreen, {super.key});

  void Function() switchScreen;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset('assets/images/logo plus.png', width: 300),
          SizedBox(height: 80),
          Text(
            'Learn Flutter!',
            style: TextStyle(
              fontSize: 25,
              color: Colors.white.withOpacity(0.65),
            ),
          ),
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white.withOpacity(0.65),
            ),
            onPressed: switchScreen,
            label: Text('Start'),
            icon: Icon(Icons.arrow_right_alt),
          ),
        ],
      ),
    );
  }
}
