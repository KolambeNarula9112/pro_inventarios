
import 'package:flutter/material.dart';

void showSnackbar(context, message, {duration = 3}){
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.red),), backgroundColor: Colors.white,duration: Duration(seconds: duration)));
}