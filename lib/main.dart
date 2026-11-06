import 'package:flutter/material.dart';

// import 'package:kittymail/pages/draft_page.dart';
import 'package:kittymail/pages/recieved_page.dart';
import 'package:kittymail/themes.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: lightTheme,
      home: RecievedPage()
    );
  }
}