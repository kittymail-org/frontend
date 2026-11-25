import 'package:enough_mail/smtp.dart';
import 'package:flutter/material.dart';

import 'package:kittymail/widgets/mail.dart';

Route mailRoute(MimeMessage message, String mailboxName) {
  return PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) => Mail(message: message, mailboxName: mailboxName),
    transitionDuration: const Duration(milliseconds: 500),
    reverseTransitionDuration: const Duration(milliseconds: 500),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeInOutQuad,
        reverseCurve: Curves.easeInOutQuad
      );

      final slideIn = Tween<Offset>(
        begin: Offset(0.0, 1.0),
        end: Offset.zero
      ).animate(curved);

      final curvedSecondary = CurvedAnimation(
        parent: secondaryAnimation,
        curve: Curves.easeInOutQuad,
        reverseCurve: Curves.easeInOutQuad,
      );

      final slideOut = Tween<Offset>(
        begin: Offset.zero,
        end: Offset(0.0, -1.0)
      ).animate(curvedSecondary);

      return SlideTransition(
        position: slideOut,
        child: SlideTransition(
          position: slideIn,
          child: child,
        ),
      );
    },
  );
}

Route pageRoute(Widget widget) {
  return PageRouteBuilder(
    // opaque: true,
    pageBuilder: (context, animation, secondaryAnimation) => widget,
    transitionDuration: const Duration(milliseconds: 300),
    reverseTransitionDuration: const Duration(milliseconds: 300),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeInOutQuad,
        reverseCurve: Curves.easeInOutQuad
      );

      final slide = Tween<Offset>(
        begin: const Offset(1.0, 0.0),
        end: Offset.zero
      ).animate(curved);

      final fade = Tween<double>(
        begin: 0.0,
        end: 1.0
      ).animate(curved);

      final curvedSecondary = CurvedAnimation(
        parent: secondaryAnimation,
        curve: Curves.easeInOutQuad
      );

      final slideSecondary = Tween<Offset>(
        begin: Offset.zero,
        end: const Offset(1.0, 0.0),
      ).animate(curvedSecondary);

      return SlideTransition(
          position: slideSecondary,
          child: FadeTransition(
            opacity: fade,
            child: SlideTransition(
              position: slide,
              child: child, 
            )
          )
      );
    },
  );
}