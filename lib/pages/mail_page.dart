import 'package:flutter/material.dart';

import 'package:kittymail/animations.dart';
import 'package:kittymail/mail_list.dart';
import 'package:kittymail/side_bar.dart';

class MailPage extends StatelessWidget {
  final int activeMail;

  const MailPage(this.activeMail, {super.key});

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
            child: Container(
              padding: EdgeInsets.all(24),
              child: Row(
                spacing: 16,
                children: [
                  LeftSection(activeMail),

                  Expanded(
                    flex: 1,
                    child: Navigator(
                      key: mailNavigatorKey,
                      onGenerateRoute: (settings) => mailRoute(),
                    )
                  )
                ]
              )
            )
          )
        ],
      )
    );
  }
}

class LeftSection extends StatelessWidget {
  final int activeMail;

  const LeftSection(this.activeMail, {super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 326,

      child: Column(
        spacing: 16,
        children: [
          Hero(
            tag: 'title',
            child: Text(
              'Kittymail',
              style: Theme.of(context).textTheme.headlineLarge!.copyWith(color: Theme.of(context).colorScheme.tertiary)
            )
          ),

          Container(
            width: 320,
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: BoxBorder.all(
                width: 1,
                color: Theme.of(context).colorScheme.primary
              ),

              borderRadius: BorderRadius.circular(16)
            ),

            child: Text(
              'You have x unread messages',
              style: Theme.of(context).textTheme.titleMedium!.copyWith(color: Theme.of(context).colorScheme.tertiary),
            ),
          ),

          Expanded(
            flex: 1,
            child: Hero(
              tag: 'mail_list', 
              child: MailList(activeMail, true)
            )
          )
        ],
      ),
    );
  }
}