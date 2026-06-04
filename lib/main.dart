import 'package:flutter/material.dart';
import 'package:snappii_app/screens/collabration_agreement/collabration_agreement.dart';
import 'package:snappii_app/screens/setting_screen/setting_screen.dart';

void main() {
  runApp( MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key}); // Added constructor

  @override // Added override annotation
  Widget build(BuildContext context) {
    return MaterialApp( // Changed Material to MaterialApp
      home: SettingScreen(), // Ensure SettingScreen is called correctly
    );
  }
}
