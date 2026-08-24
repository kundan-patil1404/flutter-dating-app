import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

/// UI-only screen — placeholder, same note as AdmirersPage.
class EventsPage extends StatelessWidget {
  const EventsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Events')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: 5,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) => Container(
          height: 90,
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
          alignment: Alignment.center,
          child: const Icon(Icons.calendar_month_rounded, color: AppColors.primary),
        ),
      ),
    );
  }
}
