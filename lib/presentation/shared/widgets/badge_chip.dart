import 'package:flutter/material.dart';

/// Small rounded chip used for "74% Match", "98% Trust", "~5m Reply" etc.
/// Two visual variants: [onPhoto] = translucent dark chip (sits over an
/// image), otherwise a light chip for use on plain backgrounds.
class BadgeChip extends StatelessWidget {
  const BadgeChip({
    super.key,
    required this.label,
    required this.dotColor,
    this.onPhoto = false,
  });

  final String label;
  final Color dotColor;
  final bool onPhoto;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: onPhoto ? Colors.white.withOpacity(0.20) : Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              color: onPhoto ? Colors.white : const Color(0xFF1F1B1D),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
