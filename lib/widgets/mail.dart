import 'package:enough_mail/smtp.dart';
import 'package:flutter/material.dart';

import 'package:kittymail/widgets/profile_picture.dart';

class Mail extends StatelessWidget {
  final MimeMessage message;

  Mail({super.key, required this.message});

  final Map mailData = {
    'content': 'This is some example email content',
    'mail_id': 1,
    'sender': 'Example Sender',
    'sender_name': 'examplesender@example.com',
    'title': 'Example Title'
  };

  @override
  Widget build(BuildContext context) {
    String status = 'delivered';
    status = message.isSeen ? 'seen' : status;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: BoxDecoration(
          border: Border.all(
            width: 1,
            color: Theme.of(context).colorScheme.primary
          ),
          borderRadius: BorderRadius.circular(20),
          color: Theme.of(context).colorScheme.surface
        ),
        padding: EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 20,
          children: [
            Row(
              spacing: 12,
              children: [
                ProfilePicture(size: 48),

                Container(
                  padding: EdgeInsets.symmetric(vertical: 2),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        message.sender.toString(),
                        style: Theme.of(context).textTheme.titleSmall!.copyWith(color: Theme.of(context).colorScheme.tertiary),
                      ),

                      Text(
                        message.fromEmail.toString(),
                        style: Theme.of(context).textTheme.labelSmall!.copyWith(color: Theme.of(context).colorScheme.shadow),
                      )
                    ],
                  )
                ),
                
                Spacer(),

                Container(
                  height: 31,
                  width: 72,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.primary,
                    borderRadius: BorderRadius.circular(16)
                  ),

                  child: Center(
                    child: Text(
                      status,
                      style: Theme.of(context).textTheme.labelSmall!.copyWith(color: Theme.of(context).colorScheme.tertiary)
                    )
                  )
                ),

                Container(
                  height: 31,
                  width: 102,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.secondary,
                    borderRadius: BorderRadius.circular(16)
                  ),

                  child: Center(
                    child: Text(
                      message.decodeDate().toString(),
                      style: Theme.of(context).textTheme.labelSmall!.copyWith(color: Theme.of(context).colorScheme.onSecondary)
                    )
                  )
                )
              ],
            ),

            Text(
              message.decodeSubject().toString(),
              style: Theme.of(context).textTheme.titleLarge!.copyWith(color: Theme.of(context).colorScheme.tertiary),
              textAlign: TextAlign.left
            ),

            Text(
              'From: ${ message.fromEmail.toString() } · To: ${ message.to.toString().replaceAll('[', '').replaceAll(']', '') }',
              style: Theme.of(context).textTheme.labelSmall!.copyWith(color: Theme.of(context).colorScheme.shadow),
              textAlign: TextAlign.left
            ),

            Divider(
              color: Theme.of(context).colorScheme.primary
            ),

            Text(
              message.decodeContentMessage().toString(),
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: Theme.of(context).colorScheme.onSurface),
              textAlign: TextAlign.left
            ),

            Spacer(),

            Row(
              spacing: 12,
              children: [
                Container(
                  height: 37,
                  width: 80,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.secondary,
                    borderRadius: BorderRadius.circular(19)
                  ),

                  child: Center(
                    child: Text(
                      'Reply',
                      style: Theme.of(context).textTheme.labelMedium!.copyWith(color: Theme.of(context).colorScheme.surface)
                    ),
                  )
                ),

                Container(
                  height: 37,
                  width: 123,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.secondary,
                    borderRadius: BorderRadius.circular(19)
                  ),

                  child: Center(
                    child: Text(
                      'Forward',
                      style: Theme.of(context).textTheme.labelMedium!.copyWith(color: Theme.of(context).colorScheme.surface)
                    ),
                  )
                ),

                Container(
                  height: 37,
                  width: 104,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.secondary,
                    borderRadius: BorderRadius.circular(19)
                  ),

                  child: Center(
                    child: Text(
                      'Archive',
                      style: Theme.of(context).textTheme.labelMedium!.copyWith(color: Theme.of(context).colorScheme.surface)
                    ),
                  )
                )
              ]
            )
          ],
        )
      )
    );
  }
}