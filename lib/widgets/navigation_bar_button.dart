import 'package:flutter/material.dart';

import 'package:kittymail/utility/navigator_keys.dart';
import 'package:kittymail/utility/routes.dart';

class NavigationBarButton extends StatelessWidget {
  final Widget widget;
  final IconData icon;
  final bool active;
  final VoidCallback callback;
  final bool? allowReactivation;

  const NavigationBarButton({super.key, required this.widget, required this.icon, required this.active, required this.callback, this.allowReactivation});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Ink(
        width: 60,
        height: 60,

        decoration: BoxDecoration(
          border: Border.all(
            width: 1,
            color: active ? Colors.transparent : Theme.of(context).colorScheme.primary
          ),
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