import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:hoot_clone/pages/navigationbar.dart';

void main() {
  runApp(DevicePreview(builder: (_)=> HootApp()));
}

class HootApp extends StatelessWidget {
  const HootApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.light(),
      debugShowCheckedModeBanner: false,
      home: ToogleBar(),
    );
  }
}
