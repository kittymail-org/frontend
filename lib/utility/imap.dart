import 'package:enough_mail/imap.dart';

class ImapService {
  final String user;
  final String password;

  const ImapService(this.user, this.password);

  static const host = '23.88.106.174';
  static const port = 1143;
  
  Future<List<MimeMessage>> getMessages() async {
    final client = ImapClient(isLogEnabled: false);
    try {
      await client.connectToServer(host, port, isSecure: false);
      await client.login(user, password);

      final mailboxes = await client.listMailboxes();
      print('mailboxes: $mailboxes');

      await client.selectInbox();
      final fetchResult = await client.fetchRecentMessages(messageCount: 3, criteria: 'BODY.PEEK[]');

      await client.logout();

      return fetchResult.messages;
    } on ImapException catch (e) {
      print('IMAP failed with $e');
      rethrow;
    }
  }
}