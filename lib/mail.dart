import 'package:flutter/material.dart';

class ProfilePicture extends StatelessWidget {
  const ProfilePicture({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      width: 44,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.secondary,
        borderRadius: BorderRadius.circular(22)
      ),
    );
  }
}

class Mail extends StatelessWidget {
  Mail({super.key});

  final Map mailData = {
    'content': 'This is some example email content',
    'mail_id': 1,
    'sender': 'Example Sender',
    'sender_name': 'examplesender@example.com',
    'title': 'Example Title'
  };

  @override
  Widget build(BuildContext context) {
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
                ProfilePicture(),

                Container(
                  padding: EdgeInsets.symmetric(vertical: 2),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        mailData['sender'],
                        style: Theme.of(context).textTheme.titleSmall!.copyWith(color: Theme.of(context).colorScheme.tertiary),
                      ),

                      Text(
                        mailData['sender_name'],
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
                      'Status',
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
                      'Date',
                      style: Theme.of(context).textTheme.labelSmall!.copyWith(color: Theme.of(context).colorScheme.onSecondary)
                    )
                  )
                )
              ],
            ),

            Text(
              mailData['title'],
              style: Theme.of(context).textTheme.titleLarge!.copyWith(color: Theme.of(context).colorScheme.tertiary),
              textAlign: TextAlign.left
            ),

            Text(
              'From: ${ mailData['sender'] } · To: Person2',
              style: Theme.of(context).textTheme.labelSmall!.copyWith(color: Theme.of(context).colorScheme.shadow),
              textAlign: TextAlign.left
            ),

            Divider(
              color: Theme.of(context).colorScheme.primary
            ),

            Text(
              mailData['content'],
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