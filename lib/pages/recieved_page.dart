import 'package:flutter/material.dart';
import 'package:kittymail/mail_list.dart';

class RecievedPage extends StatelessWidget {
  const RecievedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Container(
        padding: EdgeInsets.all(24),
        child: Column(
          spacing: 16,
          children: [
            Row(
              children: [
                Hero(
                  tag: 'title',
                  child: Text(
                    'Kittymail',
                    style: Theme.of(context).textTheme.headlineLarge!.copyWith(color: Theme.of(context).colorScheme.tertiary)
                  )
                ),
                

                Spacer(),

                Container(
                  height: 62,
                  width: 62,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.secondary,
                    borderRadius: BorderRadius.circular(50)
                  ),
                )
              ]
            ),

            Expanded(
              flex: 1,
              child: Hero(
                tag: 'mail_list', 
                child: MailList(-1, false)
              )
            )
          ]
        )
      ),
    );
  }
}