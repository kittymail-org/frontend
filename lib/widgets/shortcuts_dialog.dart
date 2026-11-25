import 'package:flutter/material.dart';

class ShowDialogShortcuts extends StatelessWidget {
  const ShowDialogShortcuts({super.key});

  @override
  Widget build(BuildContext context) {
    return const DialogShortcuts();
  }
}

class DialogShortcuts extends StatelessWidget {
  const DialogShortcuts({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 62,
      height: 62,
      child: IconButton(
        tooltip: 'Keyboard shortcuts',
        onPressed: () => _dialogBuilder(context),
        style: IconButton.styleFrom(
          backgroundColor: Theme.of(context).colorScheme.surface,
          foregroundColor: Theme.of(context).colorScheme.tertiary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: Theme.of(context).colorScheme.primary),
          ),
        ),
        icon: const Icon(Icons.help_outline, size: 30),
      ),
    );
  }

  Future<void> _dialogBuilder(BuildContext context) {
    return showDialog<void>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          insetPadding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 24,
          ),
          title: const Text('Keyboard'),
          content: const SingleChildScrollView(
            child: Text(
              'Control + H - opens received mailbox\n'
              'Control + D - opens draft\n'
              'Control + S - opens sent\n'
              'Control + A - opens archive',
            ),
          ),
          actions: <Widget>[
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('OK'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }
}
