import '../core/api_client.dart';
import '../models/cdss_models.dart';

class CdssService {
  CdssService(this._client);

  final ApiClient _client;

  Future<PagedResult<Disease>> getDiseases({int page = 0, int size = 20}) async {
    final res = await _client.dio.get(
      'diseases',
      queryParameters: {'page': page, 'size': size},
    );
    return _parsePagedResult(
      res.data,
      (e) => Disease.fromJson(e as Map<String, dynamic>),
    );
  }

  Future<Disease> getDisease(int id) async {
    final res = await _client.dio.get('diseases/$id');
    final data =
        (res.data as Map<String, dynamic>)['data'] as Map<String, dynamic>;
    return Disease.fromJson(data);
  }

  Future<PagedResult<Symptom>> getSymptoms({int page = 0, int size = 20}) async {
    final res = await _client.dio.get(
      'symptoms',
      queryParameters: {'page': page, 'size': size},
    );
    return _parsePagedResult(
      res.data,
      (e) => Symptom.fromJson(e as Map<String, dynamic>),
    );
  }

  Future<Symptom> getSymptom(int id) async {
    final res = await _client.dio.get('symptoms/$id');
    final data =
        (res.data as Map<String, dynamic>)['data'] as Map<String, dynamic>;
    return Symptom.fromJson(data);
  }

  PagedResult<T> _parsePagedResult<T>(
    dynamic responseData,
    T Function(dynamic) fromJson,
  ) {
    final wrapper =
        (responseData as Map<String, dynamic>)['data'] as Map<String, dynamic>;
    final items =
        (wrapper['content'] as List).map(fromJson).toList();
    return PagedResult(
      items: items,
      page: wrapper['page'] as int,
      totalPages: wrapper['totalPages'] as int,
      last: wrapper['last'] as bool,
    );
  }
}
