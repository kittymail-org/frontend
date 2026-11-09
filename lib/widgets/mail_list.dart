import 'package:enough_mail/smtp.dart';
import 'package:flutter/material.dart';

import 'package:kittymail/pages/mail_page.dart';

import 'package:kittymail/utility/navigator_keys.dart';
import 'package:kittymail/utility/routes.dart';
import 'package:kittymail/utility/imap.dart';

import 'package:kittymail/widgets/profile_picture.dart';

class MailPreview extends StatelessWidget {
  final int? activeMessage;
  final MimeMessage message;
  final List<MimeMessage> messages;
  final bool useNavigatorKey;
  final VoidCallback callback;

  const MailPreview({super.key, this.activeMessage, required this.messages, required this.message, required this.useNavigatorKey, required this.callback});

  @override
  Widget build(BuildContext context) {
    final bool isActive = activeMessage == message.uid;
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
                if (isActive) return;

                callback();
                if(useNavigatorKey == true) {
                  mailNavigatorKey.currentState?.push(mailRoute());

                  return;
                }

                pageNavigatorKey.currentState?.push(pageRoute(MailPage(activeMessage: message.uid, messages: messages)));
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
                            message.sender.toString(),
                            style: Theme.of(context).textTheme.labelLarge!.copyWith(color: Theme.of(context).colorScheme.tertiary),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1
                          ),

                          Text(
                            message.decodeSubject().toString(),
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
  final int? activeMessage;
  final bool useNavigatorKey;
  final List<MimeMessage>? messages;
  const MailList({super.key, required this.activeMessage, required this.useNavigatorKey, this.messages});

  @override
  State<MailList> createState() => _MailListState();
}

class _MailListState extends State<MailList> {
  late Future<List<MimeMessage>> messagesFuture;
  int? activeMessage;

  List<Widget> createMailPreviews(List<MimeMessage> messages, bool useNavigatorKey) {
    return [
      for(final message in messages)
        MailPreview(
          messages: messages,

          activeMessage: activeMessage ?? widget.activeMessage,
          message: message,
          useNavigatorKey: useNavigatorKey,
          callback: () => setState(() => activeMessage = message.uid)
        ),
    ];
  }

  Widget previewList(List<MimeMessage> messages) {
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
            children: createMailPreviews(messages, widget.useNavigatorKey),
          )
        ]
      )
    );
  }

  @override
  void initState() {
    super.initState();

    const ImapService imap = ImapService('testusername', 'testpassword');
    messagesFuture = imap.getMessages(); 
  }

  @override
  Widget build(BuildContext context) {
    print(widget.messages);

    if(widget.messages != null) {
      return previewList(widget.messages!);
    }

    return FutureBuilder(
      future: messagesFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }

        // Error
        if (snapshot.hasError) {
          return Center(
            child: Text('Error: ${snapshot.error}'),
          );
        }

        // No messages
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(
            child: Text('No emails found'),
          );
        }

        final messages = snapshot.data!;

        return previewList(messages);
      }
    );
  }
}