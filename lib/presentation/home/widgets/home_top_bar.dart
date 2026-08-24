import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class HomeTopBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeTopBar({
    super.key,
    required this.dailyCount,
    required this.hasUnreadNotifications,
    required this.onMenuTap,
    required this.onNotificationsTap,
  });

  final int dailyCount;
  final bool hasUnreadNotifications;
  final VoidCallback onMenuTap;
  final VoidCallback onNotificationsTap;

  @override
  Size get preferredSize => const Size.fromHeight(65);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: SizedBox(
        height: preferredSize.height,
        child: Container(
          color: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              _circleIcon(icon: Icons.menu_rounded, onTap: onMenuTap),
              const Spacer(),
              _dailyPill(),
              const Spacer(),
              _circleIcon(icon: Icons.bolt_rounded, onTap: () {}),
              const SizedBox(width: 8),
              _circleIcon(icon: Icons.shield_outlined, onTap: () {}),
              const SizedBox(width: 8),
              _circleIcon(
                icon: Icons.notifications_none_rounded,
                onTap: onNotificationsTap,
                showDot: hasUnreadNotifications,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _dailyPill() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.10),
            blurRadius: 12,
            spreadRadius: 1,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.circle, size: 8, color: AppColors.primary),
          const SizedBox(width: 6),
          Text(
            'Daily $dailyCount',
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _circleIcon({
    required IconData icon,
    required VoidCallback onTap,
    bool showDot = false,
  }) {
    return InkWell(
      onTap: onTap,
      customBorder: const CircleBorder(),
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.10),
            blurRadius: 12,
            spreadRadius: 1,
            offset: const Offset(0, 4),
          ),
        ],),
        child: Stack(
          children: [
            Center(child: Icon(icon, size: 20, color: const Color(0xFF1F1B1D))),
            if (showDot)
              Positioned(
                right: 9,
                top: 9,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
