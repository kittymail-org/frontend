import 'package:flutter/material.dart';
import 'package:kittymail/pages/draft_page.dart';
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
      pageRoute(const RecievedPage("INBOX")),
        (route) => false,
    );
  }
}

class GoSent extends Intent {
  const GoSent();
}

class GoSentAction extends Action<GoSent> {
  @override
  void invoke(GoSent intent) {
    sideBarKey.currentState?.select(2);
    pageNavigatorKey.currentState?.pushAndRemoveUntil(
      pageRoute(const RecievedPage("Sent")),
        (route) => false,
    );
  }
}

class GoArchive extends Intent {
  const GoArchive();
}

class GoArchiveAction extends Action<GoArchive> {
  @override
  void invoke(GoArchive intent) {
    sideBarKey.currentState?.select(3);
    pageNavigatorKey.currentState?.pushAndRemoveUntil(
      pageRoute(const RecievedPage("Archive")),
        (route) => false,
    );
  }
}


class CreateDraft extends Intent {
  const CreateDraft();
}

class CreateDraftAction extends Action<CreateDraft> {
  @override
  void invoke(CreateDraft intent){
    sideBarKey.currentState?.select(5);
    pageNavigatorKey.currentState?.pushAndRemoveUntil(
      pageRoute(const DraftPage()),
        (route) => false,
      );
  }
}