import 'package:flutter/material.dart';

import 'package:kittymail/pages/recieved_page.dart';
import 'package:kittymail/pages/draft_page.dart';

class SideBar extends StatelessWidget {
  final int active_id;
  const SideBar({super.key, required this.active_id});



  @override
  Widget build(BuildContext context) {
    return Container(
      width: 102,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      color: Theme.of(context).colorScheme.primary,
      child: Column(
        spacing: 20,
        children: [
          Material(
            color: Colors.transparent,
            child: Ink(
              height: 56,
              width: 62,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: active_id == 1 ? Theme.of(context).colorScheme.secondary : Theme.of(context).colorScheme.surface,
              ),

              child: InkWell(
                onTap: () => {
                  Navigator.of(context).push(MaterialPageRoute(builder: (context) => RecievedPage()))
                },
                borderRadius: BorderRadius.circular(16),
                highlightColor: Theme.of(context).colorScheme.secondary,
                splashColor: Theme.of(context).colorScheme.secondary,

                child: Icon(
                  Icons.inbox_outlined,
                  color: active_id == 1 ? Theme.of(context).colorScheme.surface : Theme.of(context).colorScheme.tertiary
                )
              )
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

          Material(
            color: Colors.transparent,
            child: Ink(
              height: 56,
              width: 62,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: active_id == 4 ? Theme.of(context).colorScheme.secondary : Theme.of(context).colorScheme.surface,
              ),

              child: InkWell(
                onTap: () => {
                  Navigator.of(context).push(MaterialPageRoute(builder: (context) => DraftPage()))
                },
                borderRadius: BorderRadius.circular(16),
                highlightColor: Theme.of(context).colorScheme.secondary,
                splashColor: Theme.of(context).colorScheme.secondary,

                child: Icon(
                  Icons.file_copy_outlined,
                  color: active_id == 4 ? Theme.of(context).colorScheme.surface : Theme.of(context).colorScheme.tertiary
                )
              )
            )
          ),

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