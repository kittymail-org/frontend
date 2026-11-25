import 'package:enough_mail/imap.dart';

class ImapService {
  ImapService() {
    _client = ImapClient(isLogEnabled: false);
  }

  static const host = '23.88.106.174';
  static const port = 1143;
  
  late String user;
  late String password;
  late final ImapClient _client;
  late final _connection = _connect();

  Future<void> _connect() async {
    await _client.connectToServer(host, port, isSecure: false);
    await _client.login(user, password);

    var mailboxes = await _client.listMailboxes();

    final requiredMailboxes = ['INBOX', 'Sent', 'Archive'];

    for (final entry in requiredMailboxes) {
      final exists = mailboxes.any((box) {
        return box.name == entry;
      });

      if (!exists) {
        try {
          await _client.createMailbox(entry);
        } catch (e) {
          mailboxes = await _client.listMailboxes();

          final created = mailboxes.any((box) => box.name == entry);

          if (!created) {
            rethrow;
          }

          print(
            'Mailbox $entry was created successfully; '
            'ignoring createMailbox verification error: $e',
          );
        }
      }
    }

    await _client.selectInbox();
  }

  Future<void> _ensureConnected() => _connection;

  Future<List<MimeMessage>> getMessages(String mailboxName) async {
    await _ensureConnected();
    try {
      final mailbox = await _client.selectMailboxByPath(mailboxName);
      final exists = mailbox.messagesExists;
      
      if (exists == 0) return [];

      final from = exists > 50 ? exists - 50 + 1 : 1;
      final sequence = MessageSequence.fromRange(from, exists);

      final result = await _client.fetchMessages(
        sequence,
        '(UID FLAGS INTERNALDATE BODY.PEEK[])',
      );

      return result.messages.reversed.toList();
    } on ImapException catch (e) {
      print('IMAP failed with $e');
      rethrow;
    }
  }

  Future<List<MimeMessage>> getUnseenMessages() async {
    await _ensureConnected();
    try {
      final searchResult = await _client.searchMessages(
        searchCriteria: 'UNSEEN',
      );

      final sequence = searchResult.matchingSequence;
      if (sequence == null || sequence.isEmpty) {
        return [];
      }
      final result = await _client.fetchMessages(
        sequence,
        '(UID FLAGS INTERNALDATE BODY.PEEK[])',
      );
      return result.messages.reversed.toList();
    } on ImapException catch (e) {
      print('IMAP failed with $e');
      rethrow;
    }
  }

  Future<void> markMessageSeen(int sequenceId) async {
    await _ensureConnected();
    try {
      // await _client.selectInbox();
      await _client.markSeen(MessageSequence.fromId(sequenceId));
    } on ImapException catch (e) {
      print('IMAP failed with $e');
      rethrow;
    }
  }

  Future<void> deleteMessage(int sequenceId) async {
    await _ensureConnected();
    try {
      await _client.markDeleted(MessageSequence.fromId(sequenceId));
      await _client.expunge();
    } on ImapException catch (e) {
      print('IMAP failed with $e');
      rethrow;
    }
  }

  Future<void> archiveMessage(int sequenceId) async {
    await _ensureConnected();
    try {
      final sequence = MessageSequence.fromId(sequenceId);

      await _client.copy(sequence, targetMailboxPath: 'Archive');

      await _client.markDeleted(sequence);
      await _client.expunge();
    } on ImapException catch (e) {
      print('IMAP failed with $e');
      rethrow;
    }
  }
}

ImapService imapService = ImapService();