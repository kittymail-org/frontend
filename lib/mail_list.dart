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
      body: Container(
        decoration: BoxDecoration(
          border: Border.all(
            width: 1,
            color: Theme.of(context).colorScheme.primary
          ),
          borderRadius: BorderRadius.circular(20)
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

class MailPreview extends StatelessWidget {
  final int activeMail;
  final Map mailPreview;
  final bool useNavigatorKey;
  final VoidCallback onSelected;

  const MailPreview(this.activeMail, this.mailPreview, this.useNavigatorKey, this.onSelected, {super.key});

  @override
  Widget build(BuildContext context) {
    final bool isActive = activeMail == mailPreview['mail_id'];
    final Color color = isActive ? Theme.of(context).colorScheme.primary : Theme.of(context).colorScheme.surface;

    return LayoutBuilder(
      builder: (context, constraints) {
        return Ink(
          width: constraints.maxWidth,
          height: 80,
          decoration: BoxDecoration(
            border: Border.all(
              color: Theme.of(context).colorScheme.primary,
              width: 1
            ),

            borderRadius: BorderRadius.circular(16),
            color: color
          ),
          child: InkWell(
            onTap: () {
              if (activeMail == mailPreview['mail_id']) return;

              onSelected();
              if(useNavigatorKey == true) {
                final Offset start = mailPreview['mail_id'] > activeMail ? Offset(0.0, 1.0) : Offset(0.0, -1.0);
                mailNavigatorKey.currentState?.push(mailRoute(start));

                return;
              }

              Navigator.of(context).push(mailPageRoute());
            },

            splashColor: Theme.of(context).colorScheme.secondary,
            highlightColor: Theme.of(context).colorScheme.secondary,
            hoverColor: Theme.of(context).colorScheme.primary,
            borderRadius: BorderRadius.circular(16),
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                spacing: 12,
                children: [
                  ProfilePicture(),

                  Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        mailPreview['sender'],
                        style: Theme.of(context).textTheme.labelLarge!.copyWith(color: Theme.of(context).colorScheme.tertiary),
                      ),

                      Text(
                        mailPreview['title'],
                        style: Theme.of(context).textTheme.labelMedium!.copyWith(color: Theme.of(context).colorScheme.tertiary),
                      ),
                    ],
                  ),
                
                  Spacer(),

                  Text(
                    'Date',
                    style: Theme.of(context).textTheme.labelSmall!.copyWith(color: Theme.of(context).colorScheme.shadow)
                  )
                ],
              ),
            )
          )
        );
      },
    );
  }

  Route mailRoute(Offset start) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => Mail(),
      transitionDuration: const Duration(milliseconds: 500),
      reverseTransitionDuration: const Duration(milliseconds: 500),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeInOutQuad,
          reverseCurve: Curves.easeInOutQuad
        );

        final slide = Tween<Offset>(
          begin: start,
          end: Offset.zero
        ).animate(curved);

        return SlideTransition(
            position: slide,
            child: child
        );
      },
    );
  }

  Route mailPageRoute() {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => MailPage(mailPreview['mail_id']),
      transitionDuration: const Duration(milliseconds: 500),
      reverseTransitionDuration: const Duration(milliseconds: 500),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeInOutQuad,
          reverseCurve: Curves.easeInOutQuad
        );

        final slide = Tween<Offset>(
          begin: const Offset(1.0, 0.0),
          end: Offset.zero
        ).animate(curved);

        return SlideTransition(
            position: slide,
            child: child
        );
      },
    );
  }
}

class MailList extends StatefulWidget {
  final int activeMail;
  final bool useNavigatorKey;
  const MailList(this.activeMail, this.useNavigatorKey, {super.key});

  @override
  State<MailList> createState() => _MailListState();
}

class _MailListState extends State<MailList> {
  int? activeMail;

  static const List<Map> mailPreviewListTemp = [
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
    return [
      for(final mailPreview in mailPreviewList)
        MailPreview(
          activeMail ?? widget.activeMail,
          mailPreview,
          useNavigatorKey,
          () => setState(() => activeMail = mailPreview['mail_id'])
        ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Container(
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
                style: Theme.of(context).textTheme.labelSmall!.copyWith(color: Theme.of(context).colorScheme.shadow),
              ),
            ],

          ),

          Column(
            spacing: 12,
            children: createMailPreviews(mailPreviewListTemp, widget.useNavigatorKey),
          )
        ]
      )
    );
  }
}