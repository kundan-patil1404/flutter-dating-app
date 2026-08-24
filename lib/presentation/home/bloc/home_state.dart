part of 'home_bloc.dart';

enum HomeStatus { initial, loading, success, error, refreshing }

class HomeState extends Equatable {
  const HomeState({
    this.status = HomeStatus.initial,
    this.profiles = const [],
    this.currentIndex = 0,
    this.errorMessage,
  });

  final HomeStatus status;
  final List<ProfileEntity> profiles;
  final int currentIndex;
  final String? errorMessage;

  ProfileEntity? get currentProfile =>
      currentIndex < profiles.length ? profiles[currentIndex] : null;

  bool get hasMoreProfiles => currentIndex < profiles.length;

  HomeState copyWith({
    HomeStatus? status,
    List<ProfileEntity>? profiles,
    int? currentIndex,
    String? errorMessage,
  }) {
    return HomeState(
      status: status ?? this.status,
      profiles: profiles ?? this.profiles,
      currentIndex: currentIndex ?? this.currentIndex,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, profiles, currentIndex, errorMessage];
}
