import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/error/failures.dart';
import '../../../domain/entities/profile_entity.dart';
import '../../../domain/usecases/get_home_profiles.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc(this._getHomeProfiles) : super(const HomeState()) {
    on<HomeProfilesRequested>(_onRequested);
    on<HomeProfilesRefreshed>(_onRefreshed);
    on<HomeCardSwiped>(_onCardSwiped);
  }

  final GetHomeProfiles _getHomeProfiles;

  Future<void> _onRequested(HomeProfilesRequested event, Emitter<HomeState> emit) async {
    emit(state.copyWith(status: HomeStatus.loading));
    await _fetch(emit);
  }

  Future<void> _onRefreshed(HomeProfilesRefreshed event, Emitter<HomeState> emit) async {
    emit(state.copyWith(status: HomeStatus.refreshing));
    await _fetch(emit);
  }

  Future<void> _fetch(Emitter<HomeState> emit) async {
    try {
      final profiles = await _getHomeProfiles();
      emit(state.copyWith(
        status: HomeStatus.success,
        profiles: profiles,
        currentIndex: 0,
      ));
    } on Failure catch (f) {
      emit(state.copyWith(status: HomeStatus.error, errorMessage: f.message));
    } catch (_) {
      emit(state.copyWith(status: HomeStatus.error, errorMessage: 'Something went wrong.'));
    }
  }

  void _onCardSwiped(HomeCardSwiped event, Emitter<HomeState> emit) {
    if (!state.hasMoreProfiles) return;
    emit(state.copyWith(currentIndex: state.currentIndex + 1));
  }
}
