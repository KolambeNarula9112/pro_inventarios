import 'package:flutter/material.dart';

class Inspector extends StatefulWidget {
  const Inspector({super.key});

  @override
  State<Inspector> createState() => _InspectorState();
}

class _InspectorState extends State<Inspector> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(

       appBar: AppBar(
          automaticallyImplyLeading: false,
        title: Text("Welcome"),
       ),
    );
  }
}