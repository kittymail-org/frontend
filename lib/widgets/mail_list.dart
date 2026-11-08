import 'package:flutter/material.dart';

import 'package:kittymail/pages/mail_page.dart';

import 'package:kittymail/utility/navigator_keys.dart';
import 'package:kittymail/utility/routes.dart';

import 'package:kittymail/widgets/profile_picture.dart';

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
        return Material(
          color: Colors.transparent,
          child: Ink(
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
                  mailNavigatorKey.currentState?.push(mailRoute());

                  return;
                }

                pageNavigatorKey.currentState?.push(pageRoute(MailPage(mailPreview['mail_id'])));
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
                    ProfilePicture(size: 44),

                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            mailPreview['sender'],
                            style: Theme.of(context).textTheme.labelLarge!.copyWith(color: Theme.of(context).colorScheme.tertiary),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1
                          ),

                          Text(
                            mailPreview['title'],
                            style: Theme.of(context).textTheme.labelMedium!.copyWith(color: Theme.of(context).colorScheme.tertiary),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1
                          ),
                        ],
                      )
                    ),

                    Text(
                      'Date',
                      style: Theme.of(context).textTheme.labelSmall!.copyWith(color: Theme.of(context).colorScheme.shadow)
                    )
                  ],
                ),
              )
            )
          )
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
      'sender': 'Example Sender 1DWDDAAAAAAAAAAAAAAAAAAAAAAAAA',
      'title': 'Example Title 11DWDDAAAAAAAAAAAAAAAAAAAAAAAAA'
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