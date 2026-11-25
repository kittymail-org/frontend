import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'package:kittymail/pages/recieved_page.dart';

import 'package:kittymail/utility/navigator_keys.dart';
import 'package:kittymail/utility/routes.dart';
import 'package:kittymail/utility/themes.dart';
import 'package:kittymail/widgets/bottom_bar.dart';

import 'package:kittymail/widgets/side_bar.dart';

import 'package:flutter/services.dart';
import 'package:kittymail/utility/shortcuts.dart';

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
      home: Shortcuts(
        shortcuts: {
          LogicalKeySet(
            LogicalKeyboardKey.meta,
            LogicalKeyboardKey.keyH,
          ): const GoHome(),
          LogicalKeySet(
            LogicalKeyboardKey.meta,
            LogicalKeyboardKey.keyD,
          ): const CreateDraft(),
        },
        child: Actions(
          actions: {
            GoHome: GoHomeAction(),
            CreateDraft: CreateDraftAction(),
          },
          child: Scaffold(
            resizeToAvoidBottomInset: false,
            backgroundColor: lightTheme.colorScheme.surface,
            body: LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth < 600) {
                  return Padding(
                    padding: EdgeInsets.all(24),
                    child: Column(
                      children: [
                        Expanded(
                          child: Navigator(
                            observers: [
                              HeroController(),
                            ],
                            key: pageNavigatorKey,
                            onGenerateRoute: (settings) =>
                                pageRoute(RecievedPage()),
                          ),
                        ),
                        if (MediaQuery.of(context).viewInsets.bottom == 0)
                          SizedBox(height: 24),
                        if (MediaQuery.of(context).viewInsets.bottom == 0)
                          BottomBar(),
                      ],
                    ),
                  );
                }

            return Row(
              children: [
                SideBar(key: sideBarKey),

                SizedBox(
                  height: 24,
                ),

                Expanded(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Navigator(
                      observers: [
                        HeroController(),
                      ],
                      key: pageNavigatorKey,
                      onGenerateRoute: (settings) => pageRoute(RecievedPage()),
                    ),
                  ),
                )
              ],  
            );
          },
        ),
      ),
    )
  ));
  }
}