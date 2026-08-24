import 'package:dio/dio.dart';
import '../../core/constants/app_constants.dart';
import '../../core/error/failures.dart';
import '../../core/network/api_client.dart';
import '../models/profile_model.dart';

abstract class ProfileRemoteDataSource {
  Future<List<ProfileModel>> fetchProfiles();
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  ProfileRemoteDataSourceImpl(this._client);

  final ApiClient _client;

  @override
  Future<List<ProfileModel>> fetchProfiles() async {
    try {
      final response = await _client.get<Map<String, dynamic>>(
        AppConstants.randomUserBaseUrl,
        queryParameters: {'results': AppConstants.homeUserResultsCount},
      );

      final results = response.data?['results'] as List<dynamic>? ?? [];
      return results
          .map((json) => ProfileModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionError ||
          e.type == DioExceptionType.connectionTimeout) {
        throw const NetworkFailure();
      }
      throw const ServerFailure();
    } catch (_) {
      throw const UnknownFailure();
    }
  }
}
