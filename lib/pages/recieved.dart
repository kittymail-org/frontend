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
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    'Kittymail',
                    style: TextStyle(
                      fontSize: 64,
                      color: Color.fromARGB(255, 114, 50, 114),
                    )
                  ),

                  Spacer(),

                  Container(
                    height: 62,
                    width: 62,
                    decoration: BoxDecoration(
                      color: Color.fromARGB(255, 192, 112, 208),
                      borderRadius: BorderRadius.circular(50)
                    ),
                  )
                ]
              ),

              MailList()
            ]
          )
        ),
      )
    );
    
  }
}