import 'package:enough_mail/smtp.dart';
import 'package:flutter/material.dart';

import 'package:kittymail/utility/navigator_keys.dart';
import 'package:kittymail/utility/routes.dart';

import 'package:kittymail/widgets/mail_list.dart';


class MailPage extends StatelessWidget {
  final int? activeMessage;
  final List<MimeMessage>? messages;

  const MailPage({super.key, this.activeMessage, this.messages});

  @override
  Widget build(BuildContext context) {
    if(activeMessage == null) {
      return const Placeholder();
    }

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Row(
          spacing: 16,
          children: [
            LeftSection(activeMessage: activeMessage!, messages: messages,),

            Expanded(
              child: Navigator(
                key: mailNavigatorKey,
                onGenerateRoute: (settings) => mailRoute(),
              )
            )
          ]
        )
      )
    );
  }
}

class LeftSection extends StatelessWidget {
  final int activeMessage;
  final List<MimeMessage>? messages;

  const LeftSection({super.key, required this.activeMessage, this.messages});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 326,

      child: Column(
        // crossAxisAlignment: CrossAxisAlignment.start,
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
            child: Hero(
              tag: 'mail_list', 
              child: MailList(activeMessage: activeMessage, useNavigatorKey: true, messages: messages)
            )
          )
        ],
      ),
    );
  }
}