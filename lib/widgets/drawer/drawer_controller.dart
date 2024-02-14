import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:convert';

class MyDrawerController {
  Future<List<Map<String, dynamic>>> loadItems() async {
    String jsonString =
        await rootBundle.loadString('assets/navigation.json');
    List<Map<String, dynamic>> items = List<Map<String, dynamic>>.from(
        json.decode(jsonString)['items']);
    return items;
  }
}
