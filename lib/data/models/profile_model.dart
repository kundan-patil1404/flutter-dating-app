import '../../core/utils/profile_enricher.dart';
import '../../domain/entities/profile_entity.dart';

class ProfileModel extends ProfileEntity {
  ProfileModel({
    required super.id,
    required super.name,
    required super.age,
    required super.gender,
    required super.city,
    required super.state,
    required super.photoLarge,
    required super.photoThumb,
    required super.dateOfBirth,
    required super.matchPercent,
    required super.trustPercent,
    required super.replyMinutes,
    required super.profession,
    required super.heightCm,
    required super.distanceKm,
    required super.isOnline,
    required super.isVerified,
    required super.relationshipGoal,
    required super.loveLanguage,
    required super.about,
    required super.bigDream, required super.photoMedium,
  });

  /// Maps one `results[i]` object from https://randomuser.me/api/?results=20
  /// into a full dating-profile entity, filling in the fields the API
  /// doesn't provide via [ProfileEnricher] (seeded by the user's uuid so
  /// values stay stable for that user).
  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    final uuid = json['login']?['uuid'] as String? ?? json['email'] as String;
    final enricher = ProfileEnricher(uuid);

    final nameJson = json['name'] as Map<String, dynamic>;
    final locationJson = json['location'] as Map<String, dynamic>;
    final pictureJson = json['picture'] as Map<String, dynamic>;
    final dobJson = json['dob'] as Map<String, dynamic>;

    final firstName = nameJson['first'] as String;
    final capitalizedName = firstName.isEmpty
        ? firstName
        : firstName[0].toUpperCase() + firstName.substring(1);

    return ProfileModel(
      id: uuid,
      name: capitalizedName,
      age: dobJson['age'] as int,
      gender: json['gender'] as String? ?? 'other',
      city: locationJson['city'] as String? ?? '',
      state: locationJson['state'] as String? ?? '',
      photoLarge: pictureJson['large'] as String,
      photoMedium: pictureJson['medium'] as String? ??'',
      photoThumb: pictureJson['thumbnail'] as String,
      dateOfBirth: DateTime.tryParse(dobJson['date'] as String? ?? '') ?? DateTime(2000),
      matchPercent: enricher.matchPercent(),
      trustPercent: enricher.trustPercent(),
      replyMinutes: enricher.replyMinutes(),
      profession: enricher.profession(),
      heightCm: enricher.heightCm(),
      distanceKm: enricher.distanceKm(),
      isOnline: enricher.isOnline(),
      isVerified: enricher.isVerified(),
      relationshipGoal: enricher.relationshipGoal(),
      loveLanguage: enricher.loveLanguage(),
      about: enricher.aboutText(),
      bigDream: enricher.bigDream(),
    );
  }
}
