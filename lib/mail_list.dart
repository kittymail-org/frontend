import 'package:flutter/material.dart';
import 'package:kittymail/pages/mail.dart';

final GlobalKey<NavigatorState> mailNavigatorKey = GlobalKey<NavigatorState>();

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
  const Mail({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) { 
        return Column(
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
                    children: [
                      Text(
                        'Name',
                        style: Theme.of(context).textTheme.titleSmall!.copyWith(color: Theme.of(context).colorScheme.tertiary),
                      ),

                      Text(
                        'Email',
                        style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Theme.of(context).colorScheme.shadow),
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


            SizedBox(
              width: constraints.maxWidth,
              child: Text(
                'Title',
                style: Theme.of(context).textTheme.titleLarge!.copyWith(color: Theme.of(context).colorScheme.tertiary),
                textAlign: TextAlign.left
              )
            ),

            SizedBox(
              width: constraints.maxWidth,
              child: Text(
                'From: Person1 · To: Person2',
                style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Theme.of(context).colorScheme.shadow),
                textAlign: TextAlign.left
              )
            ),

            Divider(
              color: Theme.of(context).colorScheme.primary
            ),

            SizedBox(
              width: constraints.maxWidth,
              child: Text(
                'Content',
                style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: Theme.of(context).colorScheme.onSurface, fontWeight: FontWeight(400)),
                textAlign: TextAlign.left
              )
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
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Theme.of(context).colorScheme.surface)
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
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Theme.of(context).colorScheme.surface)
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
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Theme.of(context).colorScheme.surface)
                    ),
                  )
                )
              ]
            )
          ],
        );
      }
    );
  }
}

class MailPreview extends StatelessWidget {
  final Map mailPreview;
  final bool useNavigatorKey;

  const MailPreview(this.mailPreview, this.useNavigatorKey, {super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return
        InkWell(
          onTap: () {
            if(useNavigatorKey == true) {
              mailNavigatorKey.currentState?.push(
                MaterialPageRoute(builder: (context) => const Mail())
              );
              return;
            }

            Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => MailPage()),
            );
          },

          splashColor: Theme.of(context).colorScheme.secondary,
          highlightColor: Theme.of(context).colorScheme.secondary,
          hoverColor: Theme.of(context).colorScheme.primary,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            width: constraints.maxWidth,
            height: 80,
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border.all(
                color: Theme.of(context).colorScheme.primary,
                width: 1
              ),

              borderRadius: BorderRadius.circular(16)
            ),

            child: Row(
              spacing: 12,
              children: [
                ProfilePicture(),

                Column(
                  children: [
                    Text(
                      mailPreview['sender'],
                      style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: Theme.of(context).colorScheme.tertiary),
                    ),

                    Text(
                      mailPreview['title'],
                      style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Theme.of(context).colorScheme.tertiary),
                    ),
                  ],
                ),
              
                Spacer(),

                Text(
                  'Date',
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Theme.of(context).colorScheme.shadow)
                )
              ],
            ),
          )
        );
      },
    );
  }
}

class MailList extends StatelessWidget {
  final bool useNavigatorKey;

  MailList(this.useNavigatorKey, {super.key});

  final List<Map> mailPreviewList = [
    {
      'mail_id': 1,
      'sender': 'Example Sender 1',
      'title': 'Example Title 1'
    },
    {
      'mail_id': 2,
      'sender': 'Example Sender 2',
      'title': 'Example Title 2'
    },
    {
      'mail_id': 3,
      'sender': 'Example Sender 3',
      'title': 'Example Title 3'
    },
  ];

  List<Widget> createMailPreviews(List<Map> mailPreviewList, bool useNavigatorKey) {
    List<Widget> mailPreviews = [];

    for(var i = 0; i < mailPreviewList.length; i++) {
      mailPreviews.add(MailPreview(mailPreviewList[i], useNavigatorKey));
    }

    return mailPreviews;
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 1,
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: BoxBorder.all(
            color: Theme.of(context).colorScheme.primary,
            width: 1
          )
        ),
        child: Column(
          spacing: 12,
          children: [
            Row(
              children: [
                Text(
                  'Recieved',
                  style: Theme.of(context).textTheme.titleMedium!.copyWith(color: Theme.of(context).colorScheme.tertiary),
                ),

                Spacer(),

                Text(
                  'xxx unread',
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Theme.of(context).colorScheme.shadow),
                ),
              ],

            ),

            Column(
              spacing: 12,
              children: createMailPreviews(mailPreviewList, useNavigatorKey),
            )
          ]
        )
      )
    );
  }
}