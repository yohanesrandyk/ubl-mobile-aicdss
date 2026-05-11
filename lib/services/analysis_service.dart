import '../core/api_client.dart';
import '../models/analysis_models.dart';
import '../models/cdss_models.dart';

class AnalysisService {
  AnalysisService(this._client);

  final ApiClient _client;

  // ── Session lifecycle ────────────────────────────────────────

  Future<AnalysisSession> startSession() async {
    final res = await _client.dio.post('analysis/sessions');
    final data =
        (res.data as Map<String, dynamic>)['data'] as Map<String, dynamic>;
    return AnalysisSession.fromJson(data);
  }

  Future<TurnResult> submitTurn(int sessionId, List<int> symptomIds) async {
    final res = await _client.dio.post(
      'analysis/sessions/$sessionId/turns',
      data: {'symptomIds': symptomIds},
    );
    final data =
        (res.data as Map<String, dynamic>)['data'] as Map<String, dynamic>;
    return TurnResult.fromJson(data);
  }

  Future<UserAnalysis> completeSession(int sessionId) async {
    final res =
        await _client.dio.post('analysis/sessions/$sessionId/complete');
    final data =
        (res.data as Map<String, dynamic>)['data'] as Map<String, dynamic>;
    return UserAnalysis.fromJson(data);
  }

  // ── Session listing ──────────────────────────────────────────

  Future<List<AnalysisSession>> getSessions() async {
    final res = await _client.dio.get('analysis/sessions');
    final data = (res.data as Map<String, dynamic>)['data'] as List;
    return data
        .map((e) => AnalysisSession.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<AnalysisSession> getSession(int id) async {
    final res = await _client.dio.get('analysis/sessions/$id');
    final data =
        (res.data as Map<String, dynamic>)['data'] as Map<String, dynamic>;
    return AnalysisSession.fromJson(data);
  }

  // ── Diagnosis history ────────────────────────────────────────

  Future<List<UserAnalysis>> getHistory() async {
    final res = await _client.dio.get('analysis');
    final data = (res.data as Map<String, dynamic>)['data'] as List;
    return data
        .map((e) => UserAnalysis.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> deleteHistory(int id) async {
    await _client.dio.delete('analysis/$id');
  }

  // ── Symptom list for initial picker ─────────────────────────

  Future<List<Symptom>> getSymptoms({int size = 100}) async {
    final res = await _client.dio
        .get('symptoms', queryParameters: {'page': 0, 'size': size});
    final wrapper =
        (res.data as Map<String, dynamic>)['data'] as Map<String, dynamic>;
    return (wrapper['content'] as List)
        .map((e) => Symptom.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
