import 'package:flutter/material.dart';
import 'package:kittymail/mail_list.dart';

class RecievedPage extends StatelessWidget {
  const RecievedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Container(
          padding: EdgeInsets.all(24),
          child: Row(
            children: [
              MailList(),

              Mail()
            ]
          )
        )
      )
    );
  }
}

class Mail extends StatelessWidget {
  const Mail({super.key});

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}