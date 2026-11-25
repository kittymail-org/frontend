import 'package:flutter/material.dart';
import 'package:kittymail/pages/recieved_page.dart';
import 'package:kittymail/utility/navigator_keys.dart';
import 'package:kittymail/utility/routes.dart';
import 'package:kittymail/widgets/side_bar.dart';

class GoHome extends Intent {
  const GoHome();
}

class GoHomeAction extends Action<GoHome> {
  @override
  void invoke(GoHome intent) {
    sideBarKey.currentState?.select(1);
    pageNavigatorKey.currentState?.pushAndRemoveUntil(
      pageRoute(const RecievedPage()),
      (route) => false,
    );
  }
}
