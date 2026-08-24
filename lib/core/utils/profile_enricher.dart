import 'dart:math';
import '../constants/app_constants.dart';

/// randomuser.me gives us real name/age/location/photo/gender/email etc,
/// but a dating app needs extra fields (match %, trust %, height, love
/// language, career...) that the API simply doesn't have.
///
/// We derive those deterministically from a seed (the user's `login.uuid`
/// from the API) so the same user always gets the same generated values —
/// no flicker/re-shuffle on rebuild, and it's easy to swap this out for a
/// real backend field later without touching the UI layer.
class ProfileEnricher {
  ProfileEnricher(String seed) : _rng = Random(seed.hashCode);

  final Random _rng;

  int matchPercent() => 60 + _rng.nextInt(38); // 60–97
  int trustPercent() => 85 + _rng.nextInt(14); // 85–98
  int replyMinutes() => 1 + _rng.nextInt(15);

  String profession() =>
      AppConstants.professions[_rng.nextInt(AppConstants.professions.length)];

  String relationshipGoal() =>
      AppConstants.relationshipGoals[_rng.nextInt(AppConstants.relationshipGoals.length)];

  String loveLanguage() =>
      AppConstants.loveLanguages[_rng.nextInt(AppConstants.loveLanguages.length)];

  double heightCm() => 155 + _rng.nextInt(30).toDouble(); // 155–185cm

  double distanceKm() => 1 + _rng.nextDouble() * 12;

  bool isOnline() => _rng.nextDouble() > 0.4;

  bool isVerified() => _rng.nextDouble() > 0.3;

  String aboutText() {
    const options = [
      'Building products by day, planning my next trek by night. '
          'Looking for someone equally driven and equally curious.',
      'Coffee first, conversation after. Big believer in slow mornings '
          'and spontaneous weekend plans.',
      'Creative soul with a practical streak. Let\'s trade playlists '
          'before we trade life stories.',
      'Dog person, foodie, forever exploring new cafés around the city.',
    ];
    return options[_rng.nextInt(options.length)];
  }

  String bigDream() {
    const options = [
      'Launch my own sustainable label — handcrafted, slow-made with '
          'heart. Also want to travel every design capital before 30.',
      'Open a small studio of my own and mentor beginners in the craft.',
      'Save up for a year of travel while working remotely.',
    ];
    return options[_rng.nextInt(options.length)];
  }
}
