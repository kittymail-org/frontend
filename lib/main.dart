import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'package:kittymail/pages/recieved_page.dart';
import 'package:kittymail/navigator_keys.dart';
import 'package:kittymail/side_bar.dart';
import 'package:kittymail/routes.dart';
import 'package:kittymail/themes.dart';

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
      supportedLocales: const [
        Locale('en'),
      ],
      debugShowCheckedModeBanner: false,
      theme: lightTheme,
      home: Scaffold(
        backgroundColor: lightTheme.colorScheme.surface,
        body: Row(
          children: [
            SideBar(activeId: 1),

            Expanded(
              flex: 1,
              child: Navigator(
                observers: [
                  HeroController()
                ],
                key: pageNavigatorKey,
                onGenerateRoute: (settings) => pageRoute(RecievedPage()),
              ),
            )
          ],
        )
      )
    );
  }
}