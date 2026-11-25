import 'package:flutter/material.dart';

import 'package:kittymail/pages/recieved_page.dart';
import 'package:kittymail/pages/draft_page.dart';

import 'package:kittymail/widgets/navigation_bar_button.dart';

class BottomBar extends StatefulWidget {
  const BottomBar({super.key});

  static const buttons = [
    {
      "widget": RecievedPage("INBOX"),
      "icon": Icons.inbox_outlined,
      "reactivation": true
    },

    {
      "widget": RecievedPage("Sent"),
      "icon": Icons.near_me_outlined,
      "reactivation": true
    },

    {
      "widget": RecievedPage("Drafts"),
      "icon": Icons.description_outlined,
      "reactivation": true
    },

    {
      "widget": RecievedPage("Archive"),
      "icon": Icons.error_outlined,
      "reactivation": true
    },

    {
      "widget": DraftPage(),
      "icon": Icons.add_circle
    }
  ];

  @override
  State<BottomBar> createState() => _BottomBarState();
}

class _BottomBarState extends State<BottomBar> {
  int activeId = 1;

  @override
  Widget build(BuildContext context) {
    return 
    LayoutBuilder(
      builder: (context, constraints) {
        return Container(
          height: 100,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 20),
          decoration: BoxDecoration(
            border: Border.all(
              width: 1,
              color: Theme.of(context).colorScheme.primary
            ),
            borderRadius: BorderRadius.circular(20)
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: ShaderMask(
              shaderCallback: (bounds) {
                return const LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    Colors.transparent,
                    Colors.black,
                    Colors.black,
                    Colors.transparent,
                  ],
                  stops: [0.0, 0.03, 0.97, 1.0],
                ).createShader(bounds);
              },
              blendMode: BlendMode.dstIn,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: BottomBar.buttons.length + 2,
                itemBuilder: (_, index) {
                  if (index == 0 || index == BottomBar.buttons.length + 1) {
                    return SizedBox(width: 0);
                  }

                  final buttonData = BottomBar.buttons[index - 1];

                  return NavigationBarButton(
                    widget: buttonData["widget"] as Widget,
                    icon: buttonData["icon"] as IconData,
                    active: activeId == index,
                    callback: () => setState(() => activeId = index),
                    allowReactivation: buttonData["reactivation"] as bool?,
                  );
                },
                separatorBuilder: (_, index) {
                  if(index == 0 || index == BottomBar.buttons.length + 1) {
                    return SizedBox(width: 10);
                  }
                  double spacing = (constraints.maxWidth - (60 * BottomBar.buttons.length)) / BottomBar.buttons.length;
                  spacing = spacing < 10 ? 10 : spacing;

                  return SizedBox(width: spacing);
                },
              ),
            )
          )
        );
      },
    );
  }
}