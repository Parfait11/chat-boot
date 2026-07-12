import 'package:flutter/material.dart';
import 'package:my_app/widgets/mydrawer.widget.dart';

class ContactsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MyDrawer(),
      appBar: AppBar(
        title: Text("Contacts"),
      ),
      body: Center(
        child: Text(
          "Contacts Page ..",
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ),
    );
  }
}
