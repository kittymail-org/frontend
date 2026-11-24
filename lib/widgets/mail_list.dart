import 'package:enough_mail/imap.dart';
import 'package:enough_mail/smtp.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:kittymail/pages/mail_page.dart';

import 'package:kittymail/utility/navigator_keys.dart';
import 'package:kittymail/utility/routes.dart';
import 'package:kittymail/utility/imap.dart';

import 'package:kittymail/widgets/profile_picture.dart';

class MailPreview extends StatelessWidget {
  final int? activeMessage;
  final MimeMessage message;
  final VoidCallback callback;

  const MailPreview({
    super.key,
    this.activeMessage,
    required this.message,
    required this.callback,
  });

  @override
  Widget build(BuildContext context) {
    final bool isActive = activeMessage == message.uid;
    final Color color =
        isActive
            ? Theme.of(context).colorScheme.primary
            : Theme.of(context).colorScheme.surface;

    final DateTime date = message.decodeDate()!.toLocal();
    final String formattedDate = DateFormat('dd-MM-yyyy').format(date);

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
                width: 1,
              ),

              borderRadius: BorderRadius.circular(16),
              color: color,
            ),
            child: InkWell(
              onTap: () {
                if (isActive) return;

                callback();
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
                            style: Theme.of(
                              context,
                            ).textTheme.labelLarge!.copyWith(
                              color: Theme.of(context).colorScheme.tertiary,
                            ),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),

                          Text(
                            message.decodeSubject().toString(),
                            style: Theme.of(
                              context,
                            ).textTheme.labelMedium!.copyWith(
                              color: Theme.of(context).colorScheme.tertiary,
                            ),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ],
                      ),
                    ),

                    Text(
                      formattedDate,
                      style: Theme.of(context).textTheme.labelSmall!.copyWith(
                        color: Theme.of(context).colorScheme.shadow,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class MailList extends StatefulWidget {
  final int activeMessage;
  final bool changePages;
  final List<MimeMessage>? messages;
  const MailList({
    super.key,
    required this.activeMessage,
    required this.changePages,
    this.messages,
  });

  @override
  State<MailList> createState() => _MailListState();
}

class _MailListState extends State<MailList> {
  late Future<List<MimeMessage>> messagesFuture;

  int? unreadMessages;
  int? activeMessage;

  @override
  void initState() {
    super.initState();

    if (widget.messages == null) {
      final imap = ImapService('testusername', 'testpassword');
      messagesFuture = imap.getMessages();
    } else {
      messagesFuture = Future.value(widget.messages);
    }
  }

  int countUnreadMessages(List<MimeMessage> messages) {
    return messages.where((message) => message.isSeen != true).length;
  }

  Future<void> loadUnreadMessages() async {
    try {
      final imap = ImapService('testusername', 'testpassword');
      final unseenMessages = await imap.getUnseenMessages();

      setState(() {
        messagesFuture = Future.value(unseenMessages);
        activeMessage = null;
      });
    } catch (e) {
      debugPrint('Failed to load unseen messages: $e');
    }
  }

  Widget buildPreviews(List<MimeMessage> messages) {
    return ListView.separated(
      itemCount: messages.length,
      separatorBuilder: (_, _) => const SizedBox(height: 12),
      itemBuilder: (_, index) {
        final message = messages[index];

        return MailPreview(
          activeMessage: activeMessage ?? widget.activeMessage,
          message: message,
          callback: () async {
            setState(() => activeMessage = message.uid);
            try {
              final imap = ImapService('testusername', 'testpassword');
              await imap.markMessageSeen(message.sequenceId!);
            } catch (e) {
              debugPrint('Failed to mark message as seen: $e');
            }
            if (widget.changePages) {
              pageNavigatorKey.currentState?.push(
                pageRoute(MailPage(activeMessage: message, messages: messages)),
              );
              return;
            }

            mailNavigatorKey.currentState?.push(mailRoute(message));
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Theme.of(context).colorScheme.primary,
          width: 1,
        ),
      ),
      child: Column(
        spacing: 12,
        children: [
          Row(
            children: [
              Text(
                'Received',
                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  color: Theme.of(context).colorScheme.tertiary,
                ),
              ),
              const Spacer(),
              FutureBuilder<List<MimeMessage>>(
                future: messagesFuture,
                builder: (context, snapshot) {
                  final unread =
                      snapshot.hasData
                          ? countUnreadMessages(snapshot.data!)
                          : null;

                  return InkWell(
                    onTap: loadUnreadMessages,
                    borderRadius: BorderRadius.circular(8),
                    child: Padding(
                      padding: const EdgeInsets.all(4),
                      child: Text(
                        '${unread ?? '?'} unread',
                        style: Theme.of(context).textTheme.labelSmall!.copyWith(
                          color: Theme.of(context).colorScheme.shadow,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
          Expanded(
            child: FutureBuilder<List<MimeMessage>>(
              future: messagesFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                }

                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('No emails found'));
                }

                return buildPreviews(snapshot.data!);
              },
            ),
          ),
        ],
      ),
    );
  }
}
