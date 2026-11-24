import 'package:enough_mail/imap.dart';

class ImapService {
  ImapService();

  static const host = '23.88.106.174';
  static const port = 1143;
  
  late String user;
  late String password;

  Future<List<MimeMessage>> getMessages() async {
    final client = ImapClient(isLogEnabled: false);
    try {
      await client.connectToServer(host, port, isSecure: false);
      await client.login(user, password);
      
      final mailbox = await client.selectInbox();
      // final exists = mailbox.messagesExists;
      final exists = 50;
      if (exists == 0) return [];

      final from = exists > 50 ? exists - 50 + 1 : 1;
      final sequence = MessageSequence.fromRange(from, exists);

      final result = await client.fetchMessages(
        sequence,
        '(UID FLAGS BODY.PEEK[])',
      );

      return result.messages.reversed.toList();
    } on ImapException catch (e) {
      print('IMAP failed with $e');
      rethrow;
    }
  }
}

ImapService imapService = ImapService();