import 'package:flutter/material.dart';
import 'Quiz.dart';
import 'weather.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: Text('Tab Demo'),
            bottom: TabBar(
              tabs: [
                Tab(icon: Icon(Icons.quiz)),
                Tab(icon: Icon(Icons.cloud)),
              ],
            ),
          ),
          body: TabBarView(
            children: [
              Quiz(),
              Weather(),
            ],
          ),
        ),
      ),
    );
  }
}
