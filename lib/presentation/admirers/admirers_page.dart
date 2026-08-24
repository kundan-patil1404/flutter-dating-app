import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

/// UI-only screen — not detailed in the reference video beyond the bottom
/// nav icon, so this is a reasonable placeholder grid to fill in once you
/// have exact reference frames for it.
class AdmirersPage extends StatelessWidget {
  const AdmirersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Admirers')),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.78,
        ),
        itemCount: 8,
        itemBuilder: (context, index) => Container(
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
          alignment: Alignment.center,
          child: const Icon(Icons.favorite_rounded, color: AppColors.primary, size: 32),
        ),
      ),
    );
  }
}
