import 'package:dio/dio.dart';
import 'package:saweather/core/network/api_endpoints.dart';
import 'package:saweather/core/network/api_error_mapper.dart';
import 'package:saweather/features/location_search/data/models/search_model.dart';


class SearchRepository {
  SearchRepository(this._dio);
  final Dio _dio;

  Future<List<SearchResultModel>> searchLocations(
    String query, {
    CancelToken? cancelToken,
  }) async {
    final q = query.trim();
    if (q.isEmpty) return [];

    try {
      final res = await _dio.get(
        ApiEndpoints.search,
        queryParameters: {'q': q},
        cancelToken: cancelToken,
      );

      final list = res.data as List;
      return list
          .map((e) => SearchResultModel.fromJson(e as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw mapDioException(e);
    }
  }
}