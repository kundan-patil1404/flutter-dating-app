part of 'home_bloc.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();
  @override
  List<Object?> get props => [];
}

class HomeProfilesRequested extends HomeEvent {
  const HomeProfilesRequested();
}

class HomeProfilesRefreshed extends HomeEvent {
  const HomeProfilesRefreshed();
}

/// Fired when the top card is swiped/dismissed, so the UI can advance
/// to the next profile in the stack.
class HomeCardSwiped extends HomeEvent {
  const HomeCardSwiped();
}
