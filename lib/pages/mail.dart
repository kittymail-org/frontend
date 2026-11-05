import 'package:flutter/material.dart';
import 'package:kittymail/mail_list.dart';

class RecievedPage extends StatelessWidget {
  const RecievedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Color.fromARGB(255, 252, 252, 252),
        body: Container(
          padding: EdgeInsets.all(24),
          child: Row(
            spacing: 16,
            children: [
              SideBar(),

              Mail()
            ]
          )
        )
      )
    );
  }
}

class SideBar extends StatelessWidget {
  const SideBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 326,

      child: Column(
        spacing: 16,
        children: [
          Text(
            'Kittymail',
            style: TextStyle(
              fontFamily: 'Imperial Script',
              fontWeight: FontWeight(400),
              fontSize: 64,
              color: Color.fromARGB(255, 114, 50, 114)
            ),
          ),

          Container(
            width: 320,
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: BoxBorder.all(
                width: 1,
                color: Color.fromARGB(255, 230, 189, 230)
              ),

              borderRadius: BorderRadius.circular(16)
            ),

            child: Text(
              'Masz x nieprzeczytane wiadomosci',
              style: TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight(600),
                fontSize: 20,
                color: Color.fromARGB(255, 114, 50, 114)
              ),
            ),
          ),

          MailList()
        ],
      ),
    );
  }
}

class Mail extends StatelessWidget {
  const Mail({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 1,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            width: 1,
            color: Color.fromARGB(255, 230, 189, 230)
          ),
          borderRadius: BorderRadius.circular(20)
        ),
      ),
    );
  }
}