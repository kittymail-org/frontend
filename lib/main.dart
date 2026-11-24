import 'package:flutter/material.dart';

import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_quill/flutter_quill.dart';

import 'package:kittymail/pages/mailbox_page.dart';
import 'package:kittymail/pages/login_page.dart';

import 'package:kittymail/utility/navigator_keys.dart';
import 'package:kittymail/utility/themes.dart';
import 'package:kittymail/utility/imap.dart';
import 'package:kittymail/utility/smtp.dart';



void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  

  Future<SharedPreferences> getLoginData() async {
    return await SharedPreferences.getInstance();
  }

  @override
  Widget build(BuildContext context) {
    final Future<SharedPreferences> loginDataFuture = getLoginData();

    return MaterialApp(
      localizationsDelegates: const [
        FlutterQuillLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en'),
      ],
      debugShowCheckedModeBanner: false,
      theme: lightTheme,
      navigatorKey: appNavigatorKey,
      home: Scaffold(
        resizeToAvoidBottomInset: false,
        backgroundColor: lightTheme.colorScheme.surface,
        body: FutureBuilder<SharedPreferences>(
          future: loginDataFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }

            if (snapshot.hasError) {
              return Center(
                child: Text('Error: ${snapshot.error}'),
              );
            }

            final loginData = snapshot.data;

            if (loginData!.getString('username') == null || loginData.getString('password') == null ) {
              return LoginPage();
            }

            String username = loginData.getString('username')!;
            String password = loginData.getString('password')!;

            smtpService.user = username;
            imapService.user = username;

            smtpService.password = password;
            imapService.password = password;

            return MailboxPage();
          }
        )
      ),
    );
  }
}