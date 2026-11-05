import 'package:flutter/material.dart';
import 'package:kittymail/pages/recieved.dart';
import 'package:kittymail/side_bar.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Color.fromARGB(255, 252, 252, 252),
        body: Row(
          children: [
            SideBar(),

            Expanded(
              flex: 1,
              child: RecievedPage(),
            )
          ],
        )
      ),
    );
  }
}