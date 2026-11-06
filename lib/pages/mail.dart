import 'package:flutter/material.dart';
import 'package:kittymail/mail_list.dart';

class MailPage extends StatelessWidget {
  const MailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: Theme.of(context),
      home: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.surface,
        body: Container(
          padding: EdgeInsets.all(24),
          child: Row(
            spacing: 16,
            children: [
              SideBar(),

              MailBorder()
            ]
          )
        )
      )
    );
  }
}

class SideBar extends StatelessWidget {
  const SideBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 326,

      child: Column(
        spacing: 16,
        children: [
          Text(
            'Kittymail',
            style: Theme.of(context).textTheme.headlineLarge!.copyWith(color: Theme.of(context).colorScheme.tertiary),
          ),

          Container(
            width: 320,
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: BoxBorder.all(
                width: 1,
                color: Theme.of(context).colorScheme.primary
              ),

              borderRadius: BorderRadius.circular(16)
            ),

            child: Text(
              'Masz x nieprzeczytane wiadomosci',
              style: Theme.of(context).textTheme.titleMedium!.copyWith(color: Theme.of(context).colorScheme.tertiary),
            ),
          ),

          MailList(true)
        ],
      ),
    );
  }
}

class MailBorder extends StatelessWidget {
  const MailBorder({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 1,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            width: 1,
            color: Theme.of(context).colorScheme.primary
          ),
          borderRadius: BorderRadius.circular(20)
        ),
        padding: EdgeInsets.all(24),

        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          navigatorKey: mailNavigatorKey,
          theme: Theme.of(context),
          home: Scaffold(
            body: Mail(),
          )
        )
      ),
    );
  }
}