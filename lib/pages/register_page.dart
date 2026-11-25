import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:enough_mail/imap.dart';

import 'package:kittymail/pages/mailbox_page.dart';
import 'package:kittymail/pages/login_page.dart';

import 'package:kittymail/utility/imap.dart';
import 'package:kittymail/utility/navigator_keys.dart';
import 'package:kittymail/utility/smtp.dart';



class RegisterPage extends StatefulWidget {
  RegisterPage({super.key});

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController repeatPasswordController = TextEditingController();

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  String errorMessage = '';

  bool rememberLoginData = false;
  
  Future<void> saveLoginData(String username, String password) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString('username', username);
    prefs.setString('password', password);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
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
                    CustomTextField(label: 'Username', controller: widget.usernameController),
                    CustomTextField(label: 'Password', controller: widget.passwordController, hide: true),
                    CustomTextField(label: 'Repeat password', controller: widget.repeatPasswordController, hide: true),

                    Text(
                      errorMessage,
                      style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Theme.of(context).colorScheme.error),
                    ),

                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Checkbox(
                          hoverColor: Colors.transparent,
                          overlayColor: WidgetStateProperty.all(Colors.transparent),

                          side: BorderSide(
                            color: Theme.of(context).colorScheme.primary,
                            width: 1,
                          ),
                          value: rememberLoginData,
                          onChanged: (value) {
                            setState(() {
                              rememberLoginData = !rememberLoginData;
                            });
                          },
                        ),
                        Text(
                          "Remember me",
                          style: Theme.of(context).textTheme.bodySmall!.copyWith(color: Theme.of(context).colorScheme.shadow)
                        ),

                        Spacer(),

                        TextButton(
                          onPressed: () {
                            appNavigatorKey.currentState!.push(
                              MaterialPageRoute(
                                builder: (context) => LoginPage(),
                              ),
                            );
                          },
                          child: Text(
                            'Login',
                            style: Theme.of(context).textTheme.bodySmall!.copyWith(
                              color: Theme.of(context).colorScheme.tertiary,
                              decoration: TextDecoration.underline 
                            )
                          ),
                        )
                      ],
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
                          onTap: () async {
                            String username = widget.usernameController.text.trim();
                            String password = widget.passwordController.text.trim();
                            String repeatPassword = widget.repeatPasswordController.text.trim();

                            if(username.isEmpty || password.isEmpty) {
                              setState(() {
                                errorMessage = "Fields can't be empty.";
                              });
                              return;
                            };

                            if (repeatPassword != password) {
                              setState(() {
                                errorMessage = "Passwords must be the same.";
                              });
                              return;
                            }

                            final response = await http.post(
                              Uri.parse('http://23.88.106.174:8080/register'),
                              body: jsonEncode({
                                'name': username,
                                'password': password,
                              }),
                            );

                            if (response.statusCode != 201) {
                              setState(() {
                                errorMessage = 'Invalid data.';
                              });

                              return;
                            }

                            if(rememberLoginData == true) {
                              smtpService.user = username;
                              imapService.user = username;

                              smtpService.password = password;
                              imapService.password = password;  

                              saveLoginData(username, password);
                              
                              appNavigatorKey.currentState!.push(
                                MaterialPageRoute(
                                  builder: (context) => const MailboxPage(),
                                ),
                              );

                              return;
                            }

                            appNavigatorKey.currentState!.push(
                              MaterialPageRoute(
                                builder: (context) => LoginPage(),
                              ),
                            );
                          },
                          
                          borderRadius: BorderRadius.circular(35),
                          highlightColor: Theme.of(context).colorScheme.secondary,
                          splashColor: Theme.of(context).colorScheme.secondary,
                          
                          child: Center(
                            child: Text(
                              'Register',
                              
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
      )
    );
  }
}

class CustomTextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final bool? hide;
  const CustomTextField({super.key, required this.label, required this.controller, this.hide});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,

      obscureText: hide ?? false,

      decoration: InputDecoration(
        border: OutlineInputBorder(
          borderSide: BorderSide(color: Theme.of(context).colorScheme.primary, width: 1),
          borderRadius: BorderRadius.circular(20)
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Theme.of(context).colorScheme.primary, width: 1),
          borderRadius: BorderRadius.circular(20)
        ),
        labelText: label
      ),
    );
  }
}