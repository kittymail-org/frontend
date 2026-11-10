import 'package:flutter/material.dart';

import 'package:kittymail/pages/recieved_page.dart';
import 'package:kittymail/pages/draft_page.dart';

import 'package:kittymail/utility/navigator_keys.dart';
import 'package:kittymail/utility/routes.dart';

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
          Button(widget: RecievedPage(), icon: Icons.inbox_outlined, active: activeId == 1, callback: () => {setState(() => activeId = 1)}, allowReactivation: true,),

          Container(
            height: 62,
            width: 62,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: Theme.of(context).colorScheme.surface,
            ),
            child: Icon(
              Icons.near_me_outlined,
              color: Theme.of(context).colorScheme.tertiary,
              size: 30,
            )
          ),

          Container(
            height: 62,
            width: 62,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: Theme.of(context).colorScheme.surface,
            ),
            child: Icon(
              Icons.description_outlined,
              color: Theme.of(context).colorScheme.tertiary,
              size: 30,
            )
          ),

          Container(
            height: 62,
            width: 62,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: Theme.of(context).colorScheme.surface,
            ),
            child: Icon(
              Icons.error_outline,
              color: Theme.of(context).colorScheme.tertiary,
              size: 30,
            )
          ),

          Spacer(),

          Button(widget: DraftPage(), icon: Icons.add_circle , active: activeId == 5, callback: () => {setState(() => activeId = 5)}),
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
  final bool? allowReactivation;

  const Button({super.key, required this.widget, required this.icon, required this.active, required this.callback, this.allowReactivation});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Ink(
        height: 62,
        width: 62,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: active ? Theme.of(context).colorScheme.secondary : Theme.of(context).colorScheme.surface,
        ),

        child: InkWell(
          onTap: () {
            if(active && allowReactivation != true) return;
            callback();

            pageNavigatorKey.currentState?.pushReplacement(pageRoute(widget));
          },
          borderRadius: BorderRadius.circular(16),
          highlightColor: Theme.of(context).colorScheme.secondary,
          splashColor: Theme.of(context).colorScheme.secondary,

          child: Icon(
            icon,
            color: active ? Theme.of(context).colorScheme.surface : Theme.of(context).colorScheme.tertiary,
            size: 30,
          )
        )
      )
    );
  }
}