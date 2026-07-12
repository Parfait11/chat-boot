import 'package:flutter/material.dart';
import 'package:my_app/widgets/mydrawer.widget.dart';

class MeteoPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MyDrawer(),
      appBar: AppBar(
        title: Text("Meteo"),
      ),
      body: Center(
        child: Text(
          "Meteo Page ..",
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ),
    );
  }
}
