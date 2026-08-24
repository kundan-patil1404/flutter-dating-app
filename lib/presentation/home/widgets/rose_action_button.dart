import 'package:flutter/material.dart';

import 'compliment_sheet.dart';

class RoseActionButton extends StatelessWidget {
  final String profileName;
  final VoidCallback? onTap;

  const RoseActionButton({
    super.key,
    required this.profileName,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ??
              () {
            ComplimentSheet.show(
              context,
              profileName: profileName,
            );
          },
      child: Container(
        width: 35,
        height: 35,
        decoration: BoxDecoration(
          color: Colors.red[50],
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.pink.withOpacity(0.35),
              blurRadius: 2,
              spreadRadius: 1,
              blurStyle: BlurStyle.outer,
            ),
          ],
        ),
        alignment: Alignment.center,
        child: const Text(
          '🌹',
          style: TextStyle(
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}