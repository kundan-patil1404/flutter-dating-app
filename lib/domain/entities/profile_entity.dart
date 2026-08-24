import 'package:equatable/equatable.dart';

class ProfileEntity extends Equatable {
  const ProfileEntity({
    required this.id,
    required this.name,
    required this.age,
    required this.gender,
    required this.city,
    required this.state,
    required this.photoLarge,
    required this.photoMedium,
    required this.photoThumb,
    required this.dateOfBirth,
    required this.matchPercent,
    required this.trustPercent,
    required this.replyMinutes,
    required this.profession,
    required this.heightCm,
    required this.distanceKm,
    required this.isOnline,
    required this.isVerified,
    required this.relationshipGoal,
    required this.loveLanguage,
    required this.about,
    required this.bigDream,
  });

  final String id;
  final String name;
  final int age;
  final String gender;
  final String city;
  final String state;
  final String photoLarge;
  final String photoMedium;
  final String photoThumb;
  final DateTime dateOfBirth;

  // Dating-specific derived fields
  final int matchPercent;
  final int trustPercent;
  final int replyMinutes;
  final String profession;
  final double heightCm;
  final double distanceKm;
  final bool isOnline;
  final bool isVerified;
  final String relationshipGoal;
  final String loveLanguage;
  final String about;
  final String bigDream;



  String get heightFormatted {
    final totalInches = heightCm / 2.54;
    final feet = (totalInches / 12).floor();
    final inches = (totalInches % 12).round();
    return '$feet\'$inches" (${heightCm.round()} cm)';
  }

  @override
  List<Object?> get props => [id];
}
