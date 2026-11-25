import 'package:enough_mail/smtp.dart';

class SmtpService {
  SmtpService();

  static const host = '23.88.106.174';
  static const port = 1025;
  
  late String user;
  late String password;

  Future<void> sendMessage(
    String subject,
    String recipient,
    String body,
    String htmlBody,
    String dateTime
  ) async {
    print('$subject, $recipient, $body, $htmlBody');

    final client = SmtpClient('shizue.dev', isLogEnabled: true);
    try {
      await client.connectToServer(host, port, isSecure: false);
      await client.ehlo();

      print(client.serverInfo.authMechanisms);

      if (client.serverInfo.supportsAuth(AuthMechanism.plain)) {
        await client.authenticate(user, password, AuthMechanism.plain);
      } else if (client.serverInfo.supportsAuth(AuthMechanism.login)) {
        await client.authenticate(user, password, AuthMechanism.login);
      } else {
        return;
      }
      final builder = MessageBuilder.prepareMultipartAlternativeMessage(
        plainText: body,
        htmlText: htmlBody,
      )
        ..from = [MailAddress('Goat', 'testusername@example.com')]
        ..to = [MailAddress('Bum', recipient)]
        ..subject = subject;

      if(dateTime.isNotEmpty) {
        builder.addHeader('X-Kittymail-Scheduled-At', dateTime);
      }

      final mimeMessage = builder.buildMimeMessage();
      final sendResponse = await client.sendMessage(mimeMessage);
      print('message sent: ${sendResponse.isOkStatus}');
    } on SmtpException catch (e) {
      print('SMTP failed with $e');
    }
  }
}

SmtpService smtpService = SmtpService();