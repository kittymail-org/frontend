import 'package:flutter/material.dart';

import 'package:kittymail/widgets/profile_picture.dart';
import 'package:kittymail/widgets/mail_list.dart';

class RecievedPage extends StatelessWidget {
  final String mailboxName;
  const RecievedPage(this.mailboxName, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Column(
        spacing: 16,
        children: [
          Row(
            children: [
              Hero(
                tag: 'title',
                child: Text(
                  'Kittymail',
                  style: Theme.of(context).textTheme.headlineMedium!.copyWith(color: Theme.of(context).colorScheme.tertiary)
                )
              ),
              

              Spacer(),

              Hero(
                tag: 'profile_picture', 
                child: ProfilePicture(size: 62)
              )
            ]
          ),

          Expanded(
            child: Hero(
              tag: 'mail_list', 
              child: MailList(activeMessage: -1, changePages: true, mailboxName: this.mailboxName)
            )
          )
        ]
      ),
    );
  }
}