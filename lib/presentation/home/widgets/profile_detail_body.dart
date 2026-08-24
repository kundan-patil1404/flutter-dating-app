import 'package:cached_network_image/cached_network_image.dart';
import 'package:date_now/presentation/home/widgets/rose_action_button.dart';
import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../domain/entities/profile_entity.dart';
import '../../shared/widgets/badge_chip.dart';
import 'detail_row_card.dart';
import 'section_heading.dart';

/// Everything the user sees once they scroll the top card up and it
/// collapses into the compact header: 92%/98%/reply chips again, About,
/// The Basics, Career & Ambition, a second photo, the Dating Goal
/// banner, a lifestyle row, and one more photo.
class ProfileDetailBody extends StatelessWidget {
  const ProfileDetailBody({super.key, required this.profile});

  final ProfileEntity profile;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              BadgeChip(label: '${profile.matchPercent}% Match', dotColor: AppColors.match),
              const SizedBox(width: 8),
              BadgeChip(label: '${profile.trustPercent}% Trust', dotColor: AppColors.trust),
              const SizedBox(width: 8),
              BadgeChip(label: '~${profile.replyMinutes}m Replies', dotColor: AppColors.reply),
            ],
          ),
          const SizedBox(height: 20),
          const SectionHeading('About'),
          const SizedBox(height: 8),
          Text(profile.about, style: const TextStyle(fontSize: 14,fontWeight: FontWeight(500), height: 1.5, color: AppColors.textPrimary)),
          const SizedBox(height: 8),
          RoseActionButton(profileName: profile.name,),
          const SizedBox(height: 18),
          const Divider(color: AppColors.divider,),
          const SizedBox(height: 18),
          const SectionHeading('The Basics'),
          const SizedBox(height: 10),
          DetailRowCard(items: [
            DetailRowItem(
              icon: Icons.cake_outlined,
              label: 'Age',
              value: '${profile.age} years old',
              subValue: _formatDob(profile.dateOfBirth),
            ),
            DetailRowItem(icon: Icons.straighten_rounded, label: 'Height', value: profile.heightFormatted),
            DetailRowItem(
              icon: Icons.person_pin_circle_outlined,
              label: 'Lives in',
              value: profile.city,
              subValue: profile.state,
            ),
            DetailRowItem(icon: Icons.favorite_border_rounded, label: 'Love language', value: profile.loveLanguage),
            DetailRowItem(icon: Icons.diversity_1_outlined, label: 'Interested in', value: 'Dating'),
          ]),
          const SizedBox(height: 8),
           RoseActionButton(profileName: profile.name,),
          const SizedBox(height: 24),
          const SectionHeading('Career & Ambition'),
          const SizedBox(height: 10),
          DetailRowCard(items: [
             DetailRowItem(icon: Icons.work_outline_rounded, label: 'Work as', value: profile.profession),
            const DetailRowItem(icon: Icons.auto_awesome_outlined, label: 'Work style', value: 'Creative · Hybrid'),
            const DetailRowItem(icon: Icons.trending_up_rounded, label: 'Ambition level', value: 'HIGHLY DRIVEN'),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              const SectionHeading('Her Big Dream'),
              const SizedBox(height: 8),
              Text(profile.bigDream, style: const TextStyle(fontSize: 14, height: 1.5)),
            ],
          ),]),
          const SizedBox(height: 8),
          RoseActionButton(profileName: profile.name,),
          const SizedBox(height: 20),
          _photo(profile.photoMedium),
          const SizedBox(height: 8),
          RoseActionButton(profileName: profile.name,),
          const SizedBox(height: 20),
          const Divider(color: AppColors.divider,),
          _sleepRow(),
          const SizedBox(height: 20),
          _datingGoalBanner(),
          const SizedBox(height: 20),
          _photo(profile.photoLarge),
          const SizedBox(height: 8),
          RoseActionButton(profileName: profile.name,),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

  Widget _sleepRow() {
    return DetailRowCard(items: const [
      DetailRowItem(icon: Icons.dark_mode_outlined, label: 'Sleep', value: 'Night Owl'),
    ]);
  }

  Widget _datingGoalBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(colors: AppColors.datingGoalGradient),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('DATING GOAL',
              style: TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 0.6)),
          const SizedBox(height: 6),
          Text(profile.relationshipGoal,
              style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          const Text(
            'No pressure, no timelines — just looking for the right person to build something real with.',
            style: TextStyle(color: Colors.white, fontSize: 13, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _photo(String url) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: AspectRatio(
        aspectRatio: 4 / 5,
        child: CachedNetworkImage(imageUrl: url, fit: BoxFit.cover),
      ),
    );
  }

  String _formatDob(DateTime dob) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${dob.day} ${months[dob.month - 1]} ${dob.year}';
  }
}
