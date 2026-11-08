import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'package:kittymail/pages/recieved_page.dart';

import 'package:kittymail/utility/navigator_keys.dart';
import 'package:kittymail/utility/routes.dart';
import 'package:kittymail/utility/themes.dart';

import 'package:kittymail/widgets/side_bar.dart';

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
        body: LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth < 1000) {
              return Navigator(
                observers: [
                  HeroController(),
                ],
                key: pageNavigatorKey,
                onGenerateRoute: (settings) => pageRoute(RecievedPage()),
              );
            }

            return Row(
              children: [
                SideBar(),
                Expanded(
                  flex: 1,
                  child: Navigator(
                    observers: [
                      HeroController(),
                    ],
                    key: pageNavigatorKey,
                    onGenerateRoute: (settings) => pageRoute(RecievedPage()),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}