import '../entities/profile_entity.dart';
import '../repositories/profile_repository.dart';

/// Single-responsibility usecase — keeps the Bloc thin and testable.
class GetHomeProfiles {
  GetHomeProfiles(this._repository);

  final ProfileRepository _repository;

  Future<List<ProfileEntity>> call() => _repository.getHomeProfiles();
}
