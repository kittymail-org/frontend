import 'package:flutter/material.dart';

class ProfilePicture extends StatelessWidget {
  final double size;

  const ProfilePicture({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.secondary,
        borderRadius: BorderRadius.circular(size/2),
      ),
    );
  }
}