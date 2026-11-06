import 'package:flutter/material.dart';

class SideBar extends StatelessWidget {
  const SideBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 102,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      color: Theme.of(context).colorScheme.primary,
      child: Column(
        spacing: 20,
        children: [
          Container(
            height: 56,
            width: 62,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: Theme.of(context).colorScheme.secondary,
            ),
            child: Icon(
              Icons.inbox_outlined,
              color: Theme.of(context).colorScheme.surface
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

          Container(
            height: 56,
            width: 62,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: Theme.of(context).colorScheme.surface,
            ),
            child: Icon(
              Icons.file_copy_outlined,
              color: Theme.of(context).colorScheme.tertiary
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