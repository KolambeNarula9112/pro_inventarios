import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class Fascade extends StatelessWidget {
  const Fascade({super.key});

  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> arguments =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>;

    List<Map<String, String>> tabData = arguments['tabData'] ?? [];
    int selectedIndex = arguments['selectedIndex'] ?? -1;

    return Scaffold(
      body: selectedIndex != -1
          ? Center(
              child: Text(
                'Content for ${tabData[selectedIndex]['name']}',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            )
          : Center(
              child: Text('No tab selected.'),
            ),
    );
  }
}
