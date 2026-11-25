import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:kittymail/pages/login_page.dart';
import 'package:kittymail/pages/mailbox_page.dart';
import 'package:kittymail/utility/imap.dart';
import 'package:kittymail/utility/navigator_keys.dart';
import 'package:kittymail/utility/shortcuts.dart';
import 'package:kittymail/utility/smtp.dart';
import 'package:kittymail/utility/themes.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      localizationsDelegates: const [
        FlutterQuillLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en')],
      debugShowCheckedModeBanner: false,
      theme: lightTheme,
      home: Shortcuts(
        shortcuts: {
          LogicalKeySet(LogicalKeyboardKey.controlLeft, LogicalKeyboardKey.keyH):
            const GoHome(),
          LogicalKeySet(LogicalKeyboardKey.controlLeft, LogicalKeyboardKey.keyD):
            const CreateDraft(),
          LogicalKeySet(LogicalKeyboardKey.controlLeft, LogicalKeyboardKey.keyS):
            const GoSent(),
          LogicalKeySet(LogicalKeyboardKey.controlLeft, LogicalKeyboardKey.keyA):
            const GoArchive(),

        },
        child: Actions(
          actions: {GoHome: GoHomeAction(), CreateDraft: CreateDraftAction(), GoSent: GoSentAction(), GoArchive: GoArchiveAction()},
          child: Navigator(
            key: appNavigatorKey,
            onGenerateRoute: (settings) => MaterialPageRoute(
              builder: (context) {
                return DefaultPage();
              }, 
            ),
          ) 
        ),
      ),
    );
  }
}

class DefaultPage extends StatelessWidget {
  const DefaultPage({super.key});

  @override
  Widget build(BuildContext context) {
    final loginDataFuture = SharedPreferences.getInstance();
    
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: lightTheme.colorScheme.surface,
      body: FutureBuilder<SharedPreferences>(
        future: loginDataFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final loginData = snapshot.data!;
          final username = loginData.getString('username');
          final password = loginData.getString('password');

          if (username == null || password == null) {
            return LoginPage();
          }

          smtpService.user = username;
          imapService.user = username;
          smtpService.password = password;
          imapService.password = password;

          return MailboxPage();
        },
      )
    );
  }
}