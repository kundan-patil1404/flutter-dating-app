import 'package:dio/dio.dart';

class ApiClient {
  ApiClient() : dio = Dio(BaseOptions(
          connectTimeout: const Duration(seconds: 15),
          receiveTimeout: const Duration(seconds: 15),
        ));

  final Dio dio;

  Future<Response<T>> get<T>(String url, {Map<String, dynamic>? queryParameters}) {
    return dio.get<T>(url, queryParameters: queryParameters);
  }
}
