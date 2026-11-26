import 'package:flutter/material.dart';

import 'package:kittymail/pages/recieved_page.dart';
import 'package:kittymail/pages/draft_page.dart';

import 'package:kittymail/widgets/navigation_bar_button.dart';
import 'package:kittymail/widgets/shortcuts_dialog.dart';

final sideBarKey = GlobalKey<SideBarState>();

class SideBar extends StatefulWidget {
  const SideBar({super.key});

  @override
  State createState() => SideBarState();
}

class SideBarState extends State<SideBar> {
  int activeId = 1;

  void select(int id) => setState(() => activeId = id);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 102,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      color: Theme.of(context).colorScheme.primary,
      child: Column(
        spacing: 20,
        children: [
          NavigationBarButton(widget: RecievedPage("INBOX"), icon: Icons.inbox_outlined, active: activeId == 1, callback: () => {setState(() => activeId = 1)}, allowReactivation: true,),
          NavigationBarButton(widget: RecievedPage("Sent"), icon: Icons.near_me_outlined, active: activeId == 2, callback: () => {setState(() => activeId = 2)}, allowReactivation: true,),
          NavigationBarButton(widget: RecievedPage("Archive"), icon: Icons.error_outline, active: activeId == 4, callback: () => {setState(() => activeId = 4)}, allowReactivation: true,),

          Spacer(),

          ShowDialogShortcuts(),
          NavigationBarButton(widget: DraftPage(), icon: Icons.add_circle , active: activeId == 5, callback: () => {setState(() => activeId = 5)}),
        ],
      ),
    );
  }
}
