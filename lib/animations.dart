import 'package:flutter/material.dart';

import 'package:kittymail/mail.dart';

Route mailRoute() {
  return PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) => Mail(),
    transitionDuration: const Duration(milliseconds: 800),
    reverseTransitionDuration: const Duration(milliseconds: 800),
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