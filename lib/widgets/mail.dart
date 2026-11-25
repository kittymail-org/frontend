import 'package:flutter/material.dart';


import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:flutter_quill_delta_from_html/flutter_quill_delta_from_html.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:enough_mail/smtp.dart';
import 'package:intl/intl.dart';

import 'package:kittymail/widgets/profile_picture.dart';
import 'package:kittymail/pages/draft_page.dart';
import 'package:kittymail/pages/recieved_page.dart';
import 'package:kittymail/utility/navigator_keys.dart';
import 'package:kittymail/utility/routes.dart';
import 'package:kittymail/utility/imap.dart';


class Mail extends StatelessWidget {
  final MimeMessage message;
  final String mailboxName;
  Mail({super.key, required this.message, required this.mailboxName});

  final Map mailData = {
    'content': 'This is some example email content',
    'mail_id': 1,
    'sender': 'Example Sender',
    'sender_name': 'examplesender@example.com',
    'title': 'Example Title',
  };

  @override
  Widget build(BuildContext context) {
    String status = 'delivered';
    status = message.isSeen ? 'seen' : status;

    double screenWidth = MediaQuery.sizeOf(context).width;

    final html = message.decodeTextHtmlPart();
    final String senderUsername = message.fromEmail.toString().replaceAll('<', '').replaceAll('>', '').replaceAll(RegExp(r'@.*'), '');

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        decoration: BoxDecoration(
          border: Border.all(
            width: 1,
            color: Theme.of(context).colorScheme.primary,
          ),
          borderRadius: BorderRadius.circular(20),
          color: Theme.of(context).colorScheme.surface,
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
                        senderUsername,
                        style: Theme.of(context).textTheme.titleSmall!.copyWith(color: Theme.of(context).colorScheme.tertiary),
                      ),

                      Text(
                        message.fromEmail.toString(),
                        style: Theme.of(context).textTheme.labelSmall!.copyWith(
                          color: Theme.of(context).colorScheme.shadow,
                        ),
                      ),
                    ],
                  ),
                ),

                Spacer(),

                StatusAndDate(
                  phone: screenWidth < 600,
                  status: status,
                  date: message.decodeDate()!.toLocal(),
                ),
              ],
            ),

            Text(
              message.decodeSubject().toString(),
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Theme.of(context).colorScheme.tertiary,
              ),
              textAlign: TextAlign.left,
            ),

            Text(
              'From: ${message.fromEmail.toString()}${screenWidth < 1000 ? '\n' : ' · '}To: ${message.to.toString().replaceAll('[', '').replaceAll(']', '')}',
              style: Theme.of(context).textTheme.labelSmall!.copyWith(
                color: Theme.of(context).colorScheme.shadow,
              ),
              textAlign: TextAlign.left,
            ),

            Divider(color: Theme.of(context).colorScheme.primary),

            HtmlWidget(
              html ?? '',
              textStyle: Theme.of(context).textTheme.bodyMedium,
            ),

            Spacer(),

            Row(
              mainAxisAlignment:
                  screenWidth < 600
                      ? MainAxisAlignment.spaceBetween
                      : MainAxisAlignment.start,
              spacing: 12,
              children: [
                InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () {
                    pageNavigatorKey.currentState?.pushReplacement(pageRoute(DraftPage(
                      initialTopic: "Re: " + message.decodeSubject().toString(),
                      initialContent: Document.fromDelta(HtmlToDelta().convert(message.decodeTextHtmlPart() ?? "")),
                    )));
                  },
                  child: Container(
                    height: 37,
                    width: 80,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.secondary,
                      borderRadius: BorderRadius.circular(19),
                    ),

                    child: Center(
                      child: Text(
                        'Reply',
                        style: Theme.of(
                          context,
                        ).textTheme.labelMedium!.copyWith(
                          color: Theme.of(context).colorScheme.surface,
                        ),
                      ),
                    ),
                  ),
                ),

                InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () {
                    pageNavigatorKey.currentState?.pushReplacement(pageRoute(DraftPage(
                      initialTopic: "Fwd: " + message.decodeSubject().toString(),
                      initialContent: Document.fromDelta(HtmlToDelta().convert(message.decodeTextHtmlPart() ?? "")),
                    )));
                  },
                  child: Container(
                    height: 37,
                    width: 100,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.secondary,
                      borderRadius: BorderRadius.circular(19),
                    ),

                    child: Center(
                      child: Text(
                        'Forward',
                        style: Theme.of(
                          context,
                        ).textTheme.labelMedium!.copyWith(
                          color: Theme.of(context).colorScheme.surface,
                        ),
                      ),
                    ),
                  ),
                ),

                InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () {
                    imapService.archiveMessage(message.sequenceId!);
                    pageNavigatorKey.currentState?.pushReplacement(pageRoute(RecievedPage(mailboxName)));
                  },
                  child: Container(
                    height: 37,
                    width: 104,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.secondary,
                      borderRadius: BorderRadius.circular(19),
                    ),

                    child: Center(
                      child: Text(
                        'Archive',
                        style: Theme.of(
                          context,
                        ).textTheme.labelMedium!.copyWith(
                          color: Theme.of(context).colorScheme.surface,
                        ),
                      ),
                    ),
                  ),
                ),
                InkWell(
                  borderRadius: BorderRadius.circular(18),
                  onTap: () {
                    imapService.deleteMessage(message.sequenceId!);
                    pageNavigatorKey.currentState?.pushReplacement(pageRoute(RecievedPage(mailboxName)));
                  },
                  child: Container(
                    height: 37,
                    width: 80,
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.secondary,
                      borderRadius: BorderRadius.circular(19),
                    ),

                    child: Center(
                      child: Text(
                        'Delete',
                        style: Theme.of(
                          context,
                        ).textTheme.labelMedium!.copyWith(
                          color: Theme.of(context).colorScheme.surface,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class StatusAndDate extends StatelessWidget {
  final bool phone;

  final String status;
  final DateTime date;

  const StatusAndDate({
    super.key,
    required this.phone,
    required this.status,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat('dd-MM-yyyy').format(date);

    if (phone) {
      return Container(
        height: 31,
        width: 90,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.secondary,
          borderRadius: BorderRadius.circular(16),
        ),

        child: Center(
          child: Text(
            formattedDate,
            style: Theme.of(context).textTheme.labelSmall!.copyWith(
              color: Theme.of(context).colorScheme.onSecondary,
            ),
          ),
        ),
      );
    }
    return Row(
      children: [
        Container(
          height: 31,
          width: 72,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            borderRadius: BorderRadius.circular(16),
          ),

          child: Center(
            child: Text(
              status,
              style: Theme.of(context).textTheme.labelSmall!.copyWith(
                color: Theme.of(context).colorScheme.tertiary,
              ),
            ),
          ),
        ),

        Container(
          height: 31,
          width: 90,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.secondary,
            borderRadius: BorderRadius.circular(16),
          ),

          child: Center(
            child: Text(
              formattedDate,
              style: Theme.of(context).textTheme.labelSmall!.copyWith(
                color: Theme.of(context).colorScheme.onSecondary,
              ),
            ),
          ),
        ),
      ],
    );
  }
}