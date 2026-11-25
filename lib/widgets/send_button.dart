import 'package:flutter/material.dart';

import 'package:flutter_quill/flutter_quill.dart';
import 'package:vsc_quill_delta_to_html/vsc_quill_delta_to_html.dart';

import 'package:kittymail/utility/routes.dart';
import 'package:kittymail/utility/smtp.dart';
import 'package:kittymail/utility/navigator_keys.dart';
import 'package:kittymail/pages/recieved_page.dart';

class SendButton extends StatelessWidget {
  final TextEditingController recipientController;
  final TextEditingController dateTimeController;
  final TextEditingController subjectController;
  final QuillController bodyController;
  
  const SendButton({
    super.key,

    required this.recipientController,
    required this.dateTimeController,
    required this.subjectController,
    required this.bodyController
  });

  String getHtml(QuillController controller) {
    final delta = controller.document.toDelta().toJson();

    final converter = QuillDeltaToHtmlConverter(
      List.castFrom(delta),
      ConverterOptions.forEmail(),
    );

    return converter.convert();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Ink(
        width: 70,
        height: 70,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Theme.of(context).colorScheme.primary
        ),
        child: InkWell(
          onTap: () {        
            String subject = subjectController.text.trim();
            String recipient = recipientController.text.trim();
            String body = bodyController.document.toPlainText().trim();
            String htmlBody = getHtml(bodyController);
            String dateTime = dateTimeController.text.trim();


            smtpService.sendMessage(subject, recipient, body, htmlBody, dateTime);

            pageNavigatorKey.currentState?.pushReplacement(pageRoute(RecievedPage("INBOX")));
          },

          splashColor: Theme.of(context).colorScheme.secondary,
          highlightColor: Theme.of(context).colorScheme.secondary,
          borderRadius: BorderRadius.circular(16),

          child: Icon(
            Icons.near_me_outlined,
            color: Theme.of(context).colorScheme.tertiary,
            size: 30,
          )
        ),
      ),
    );
  }
}