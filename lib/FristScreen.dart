import 'package:flutter/material.dart';
import 'SecondScreen.dart';

class FristScreen extends StatelessWidget {
  const FristScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Frist Screen"), centerTitle: true),
      body: Center(
        child: IconButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SecondScreen()),
            );
          },
          icon: Icon(Icons.arrow_forward),
          iconSize: 48,
          color: Colors.blue,
        ),
      ),
    );
  }
}
