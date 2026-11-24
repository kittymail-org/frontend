import 'package:flutter/material.dart';

import 'package:shared_preferences/shared_preferences.dart';

import 'package:kittymail/pages/mailbox_page.dart';

import 'package:kittymail/utility/imap.dart';
import 'package:kittymail/utility/navigator_keys.dart';
import 'package:kittymail/utility/smtp.dart';


class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  static TextEditingController usernameController = TextEditingController();
  static TextEditingController passwordController = TextEditingController();

  Future<void> saveLoginData(String username, String password) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('username', username);
    prefs.setString('password', password);
  }

  @override
  Widget build(BuildContext context) {
    final ValueNotifier<bool> rememberLoginData = ValueNotifier<bool>(false);

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Hero(
            tag: 'title',
            child: Text(
              'Kittymail',
              style: Theme.of(context).textTheme.headlineLarge!.copyWith(color: Theme.of(context).colorScheme.tertiary)
            )
          ),

          SizedBox(
            height: 70
          ),

          Container(
            width: 500,

            decoration: BoxDecoration(
              border: Border.all(
                color: Theme.of(context).colorScheme.primary,
                width: 1
              ),
              borderRadius: BorderRadius.circular(20)
            ),

            child: Padding(
              padding: EdgeInsetsGeometry.symmetric(vertical: 30, horizontal: 20),
              child: Column(
                spacing: 17,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomTextField(label: 'Username', controller: usernameController),
                  CustomTextField(label: 'Password', controller: passwordController),

                  ValueListenableBuilder<bool>(
                    valueListenable: rememberLoginData,
                    builder: (context, value, child) {
                      return Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Checkbox(
                            hoverColor: Colors.transparent,
                            overlayColor: WidgetStateProperty.all(Colors.transparent),

                            side: BorderSide(
                              color: Theme.of(context).colorScheme.primary,
                              width: 1,
                            ),
                            value: rememberLoginData.value,
                            onChanged: (value) {
                              rememberLoginData.value = value ?? false;
                            },
                          ),
                          Text(
                            "Remember me",
                            style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Theme.of(context).colorScheme.shadow)
                          ),
                        ],
                      );
                    },
                  ),

                  SizedBox(
                    height: 20,
                  ),

                  Material(
                    color: Colors.transparent,

                    child: Ink(
                      height: 50,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(35),
                        color: Theme.of(context).colorScheme.secondary
                      ),

                      child: InkWell(
                        onTap: () {
                          String username = usernameController.text.trim();
                          String password = passwordController.text.trim();

                          if(username.isEmpty || password.isEmpty) return;

                          if(rememberLoginData.value == true) saveLoginData(username, password);
                        
                          smtpService.user = username;
                          imapService.user = username;

                          smtpService.password = password;
                          imapService.password = password;

                          appNavigatorKey.currentState!.push(
                            MaterialPageRoute(
                              builder: (context) => const MailboxPage(),
                            ),
                          );
                        },
                        
                        borderRadius: BorderRadius.circular(35),
                        highlightColor: Theme.of(context).colorScheme.secondary,
                        splashColor: Theme.of(context).colorScheme.secondary,
                        
                        child: Center(
                          child: Text(
                            'Login',
                            
                            style: Theme.of(context).textTheme.titleMedium!.copyWith(color: Theme.of(context).colorScheme.surface),
                          )
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}

class CustomTextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  const CustomTextField({super.key, required this.label, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,

      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderSide: BorderSide(color: Theme.of(context).colorScheme.primary, width: 1),
          borderRadius: BorderRadius.circular(20)
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Theme.of(context).colorScheme.primary, width: 1),
          borderRadius: BorderRadius.circular(20)
        ),
        labelText: '$label:'
      ),
    );
  }
}