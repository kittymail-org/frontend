import 'package:flutter/material.dart';

import 'package:kittymail/pages/recieved_page.dart';
import 'package:kittymail/pages/draft_page.dart';

import 'package:kittymail/navigator_keys.dart';
import 'package:kittymail/routes.dart';

class SideBar extends StatefulWidget {
  const SideBar({super.key});

  @override
  State<SideBar> createState() => _SideBarState();
}

class _SideBarState extends State<SideBar> {
  int activeId = 1;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 102,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      color: Theme.of(context).colorScheme.primary,
      child: Column(
        spacing: 20,
        children: [
          Button(widget: RecievedPage(), icon: Icons.inbox_outlined, active: activeId == 1, callback: () => {setState(() => activeId = 1)}),

          Container(
            height: 56,
            width: 62,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: Theme.of(context).colorScheme.surface,
            ),
            child: Icon(
              Icons.send_outlined,
              color: Theme.of(context).colorScheme.tertiary
            )
          ),

          Container(
            height: 56,
            width: 62,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: Theme.of(context).colorScheme.surface,
            ),
            child: Icon(
              Icons.warning_outlined,
              color: Theme.of(context).colorScheme.tertiary
            )
          ),

          Button(widget: DraftPage(), icon: Icons.file_copy_outlined, active: activeId == 4, callback: () => {setState(() => activeId = 4)}),

          Spacer(),

          Container(
            height: 62,
            width: 62,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: Theme.of(context).colorScheme.surface,
            ),
            child: Center(
              child: Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Theme.of(context).colorScheme.secondary,
                ),
                child: Icon(
                  Icons.add,
                  color: Theme.of(context).colorScheme.surface
                )
              )
            )
          )
        ],
      ),
    );
  }
}

class Button extends StatelessWidget {
  final Widget widget;
  final IconData icon;
  final bool active;
  final VoidCallback callback;

  const Button({super.key, required this.widget, required this.icon, required this.active, required this.callback});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Ink(
        height: 56,
        width: 62,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: active ? Theme.of(context).colorScheme.secondary : Theme.of(context).colorScheme.surface,
        ),

        child: InkWell(
          onTap: () {
            if(active) return;
            callback();

            pageNavigatorKey.currentState?.pushReplacement(pageRoute(widget));
          },
          borderRadius: BorderRadius.circular(16),
          highlightColor: Theme.of(context).colorScheme.secondary,
          splashColor: Theme.of(context).colorScheme.secondary,

          child: Icon(
            icon,
            color: active ? Theme.of(context).colorScheme.surface : Theme.of(context).colorScheme.tertiary
          )
        )
      )
    );
  }
}