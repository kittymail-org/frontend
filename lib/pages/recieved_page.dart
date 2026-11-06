import 'package:flutter/material.dart';

import 'package:kittymail/profile_picture.dart';
import 'package:kittymail/mail_list.dart';
import 'package:kittymail/side_bar.dart';


class RecievedPage extends StatelessWidget {
  const RecievedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Row(
        children: [
          Hero(
            tag: 'side_bar',
            child: SideBar(active_id: 1)
          ),

          Expanded(
            flex: 1,
            child: Padding(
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

                      Hero(
                        tag: 'profile_picture', 
                        child: ProfilePicture(size: 62)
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
            )
          )
        ],
      ),
    );
  }
}