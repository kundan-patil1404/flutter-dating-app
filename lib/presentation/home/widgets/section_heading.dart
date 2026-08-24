import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

/// Small uppercase red section label — "ABOUT", "THE BASICS",
/// "CAREER & AMBITION" etc, as seen in the expanded profile detail.
class SectionHeading extends StatelessWidget {
  const SectionHeading(this.text, {super.key});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: const TextStyle(
        color: AppColors.primary,
        fontSize: 12,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.6,
      ),
    );
  }
}
