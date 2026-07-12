import 'package:flutter/material.dart';
import 'package:my_app/widgets/mydrawer.widget.dart';

class GalleryPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: MyDrawer(),
      appBar: AppBar(
        title: Text("Gallery"),
      ),
      body: Center(
        child: Text(
          "Gallery Page ..",
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ),
    );
  }
}
