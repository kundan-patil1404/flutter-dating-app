import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import '../../../core/theme/app_colors.dart';
import '../../../domain/entities/profile_entity.dart';
import '../../shared/widgets/badge_chip.dart';

class ProfilePhotoCard extends StatelessWidget {
  const ProfilePhotoCard({
    super.key,
    required this.profile,
    required this.onRefresh,
    required this.onMore,
    required this.onRoseTap,
    required this.dragOffSet,
    this.borderRadius = 28,
  });

  final ProfileEntity profile;
  final VoidCallback onRefresh;
  final VoidCallback onMore;
  final dynamic dragOffSet;
  final VoidCallback onRoseTap;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(borderRadius),
      child: Stack(
        fit: StackFit.expand,
        children: [
          CachedNetworkImage(
            imageUrl: profile.photoLarge,
            fit: BoxFit.cover,
            filterQuality: FilterQuality.high,
            placeholder: (_, __) => Shimmer.fromColors(
              baseColor: Colors.grey.shade300,
              highlightColor: Colors.grey.shade100,
              child: Container(color: Colors.white),
            ),
            errorWidget: (_, __, ___) => Container(
              color: Colors.grey.shade300,
              child: const Icon(Icons.person, size: 80, color: Colors.white),
            ),
          ),

          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: 220,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black.withOpacity(0.75)],
                ),
              ),
            ),
          ),
          // Top-left refresh, top-right more menu.
          Positioned(
            top: 16,
            left: 16,
            child: _roundIconButton(Icons.refresh_rounded, onRefresh),
          ),
          Positioned(
            top: 16,
            right: 16,
            child: _roundIconButton(Icons.more_vert_rounded, onMore),
          ),
          // Bottom info block.
          Positioned(
            left: 16,
            right: 16,
            bottom: 16,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    BadgeChip(
                      label: '${profile.matchPercent}% Match',
                      dotColor: AppColors.match,
                      onPhoto: true,
                    ),
                    const SizedBox(width: 8),
                    BadgeChip(
                      label: '${profile.trustPercent}% Trust',
                      dotColor: AppColors.trust,
                      onPhoto: true,
                    ),
                    const SizedBox(width: 8),
                    BadgeChip(
                      label: '~${profile.replyMinutes}m Reply',
                      dotColor: AppColors.reply,
                      onPhoto: true,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    if (profile.isOnline)
                      Container(
                        width: 10,
                        height: 10,
                        margin: const EdgeInsets.only(right: 6),
                        decoration: const BoxDecoration(
                          color: AppColors.online,
                          shape: BoxShape.circle,
                        ),
                      ),
                    Text(
                      '${profile.name} ${profile.age}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    if (profile.isVerified) ...[
                      const SizedBox(width: 6),
                      const Icon(
                        Icons.verified_rounded,
                        color: AppColors.primary,
                        size: 18,
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 4),
                _infoLine(
                  Icons.location_on,
                  '${profile.city} · ${profile.distanceKm.toStringAsFixed(0)} km away',
                ),
                _infoLine(
                  Icons.work_outline_outlined,
                  '${profile.profession} · ${profile.heightFormatted}',
                ),
                _infoLine(Icons.favorite, profile.relationshipGoal),
              ],
            ),
          ),
          // Rose / compliment button.
          Positioned(
            right: 16,
            bottom: 96,
            child: GestureDetector(
              onTap: onRoseTap,
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [BoxShadow(color: Colors.pink,blurRadius: 4,blurStyle: BlurStyle.outer,spreadRadius:2)],
                ),
                alignment: Alignment.center,
                child: const Text('🌹', style: TextStyle(fontSize: 20)),
              ),
            ),
          ),
_buildSwipeLabel(dragOffSet),
        ],
      ),
    );
  }

  Widget _infoLine(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 2),
      child: Row(
        children: [
          Icon(icon, size: 13, color: Colors.white),
          const SizedBox(width: 6),
          Text(
            text,
            style: const TextStyle(color: Colors.white, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _roundIconButton(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      customBorder: const CircleBorder(),
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.9),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 18, color: const Color(0xFF1F1B1D)),
      ),
    );
  }
  Widget _buildSwipeLabel(dynamic _dragOffset) {
    final dx = _dragOffset.dx;

    if (dx == 0) {
      return const SizedBox.shrink();
    }

    final isLike = dx > 0;

    final progress = (dx.abs() / 120).clamp(0.0, 1.0);

    return Positioned(
      top: 70,
      left: isLike ? null : 24,
      right: isLike ? 24 : null,
      child: Opacity(
        opacity: progress,
        child: Transform.rotate(
          angle: isLike ? -0.12 : 0.12,
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 7,
            ),
            decoration: BoxDecoration(
              border: Border.all(
                color: isLike
                    ? Colors.green
                    : Colors.red,
                width: 3,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              isLike ? 'LIKE' : 'FLOP',
              style: TextStyle(
                color: isLike
                    ? Colors.green
                    : Colors.red,
                fontSize: 40,
                fontWeight: FontWeight.w800,
                letterSpacing: 1,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
