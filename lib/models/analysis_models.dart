import 'package:json_annotation/json_annotation.dart';

part 'analysis_models.g.dart';

@JsonSerializable()
class DiagnosisResult {
  const DiagnosisResult({
    required this.diseaseId,
    required this.diseaseName,
    required this.symptomIds,
    required this.probability,
  });

  factory DiagnosisResult.fromJson(Map<String, dynamic> json) =>
      _$DiagnosisResultFromJson(json);

  final int diseaseId;
  final String diseaseName;
  final List<int> symptomIds;
  final double probability;

  Map<String, dynamic> toJson() => _$DiagnosisResultToJson(this);
}

@JsonSerializable()
class UserAnalysis {
  const UserAnalysis({
    required this.id,
    required this.userId,
    this.sessionId,
    required this.symptomIds,
    required this.results,
    required this.topDiseaseName,
    required this.topProbability,
    this.createdAt,
  });

  factory UserAnalysis.fromJson(Map<String, dynamic> json) =>
      _$UserAnalysisFromJson(json);

  final int id;
  final int userId;
  final int? sessionId;
  final List<int> symptomIds;
  final List<DiagnosisResult> results;
  final String topDiseaseName;
  final double topProbability;
  final DateTime? createdAt;

  Map<String, dynamic> toJson() => _$UserAnalysisToJson(this);
}

// ── Session models (manual fromJson — no codegen needed) ──────

class AnalysisSession {
  const AnalysisSession({
    required this.id,
    required this.userId,
    required this.status,
    required this.accumulatedSymptomIds,
    required this.turns,
    required this.createdAt,
    this.updatedAt,
  });

  factory AnalysisSession.fromJson(Map<String, dynamic> json) =>
      AnalysisSession(
        id: (json['id'] as num).toInt(),
        userId: (json['userId'] as num).toInt(),
        status: json['status'] as String,
        accumulatedSymptomIds: (json['accumulatedSymptomIds'] as List)
            .map((e) => (e as num).toInt())
            .toList(),
        turns: (json['turns'] as List)
            .map((e) => TurnSummary.fromJson(e as Map<String, dynamic>))
            .toList(),
        createdAt: DateTime.parse(json['createdAt'] as String),
        updatedAt: json['updatedAt'] == null
            ? null
            : DateTime.parse(json['updatedAt'] as String),
      );

  final int id;
  final int userId;
  final String status;
  final List<int> accumulatedSymptomIds;
  final List<TurnSummary> turns;
  final DateTime createdAt;
  final DateTime? updatedAt;
}

class TurnSummary {
  const TurnSummary({
    required this.id,
    required this.turnNumber,
    required this.submittedSymptomIds,
    required this.createdAt,
  });

  factory TurnSummary.fromJson(Map<String, dynamic> json) => TurnSummary(
        id: (json['id'] as num).toInt(),
        turnNumber: (json['turnNumber'] as num).toInt(),
        submittedSymptomIds: (json['submittedSymptomIds'] as List)
            .map((e) => (e as num).toInt())
            .toList(),
        createdAt: DateTime.parse(json['createdAt'] as String),
      );

  final int id;
  final int turnNumber;
  final List<int> submittedSymptomIds;
  final DateTime createdAt;
}

class TurnResult {
  const TurnResult({
    required this.sessionId,
    required this.turnNumber,
    required this.accumulatedSymptomIds,
    required this.candidateDiseases,
    required this.suggestedSymptoms,
    required this.complete,
    required this.message,
  });

  factory TurnResult.fromJson(Map<String, dynamic> json) => TurnResult(
        sessionId: (json['sessionId'] as num).toInt(),
        turnNumber: (json['turnNumber'] as num).toInt(),
        accumulatedSymptomIds: (json['accumulatedSymptomIds'] as List)
            .map((e) => (e as num).toInt())
            .toList(),
        candidateDiseases: (json['candidateDiseases'] as List)
            .map((e) => DiagnosisResult.fromJson(e as Map<String, dynamic>))
            .toList(),
        suggestedSymptoms: (json['suggestedSymptoms'] as List)
            .map((e) => SuggestedSymptom.fromJson(e as Map<String, dynamic>))
            .toList(),
        complete: json['complete'] as bool,
        message: json['message'] as String,
      );

  final int sessionId;
  final int turnNumber;
  final List<int> accumulatedSymptomIds;
  final List<DiagnosisResult> candidateDiseases;
  final List<SuggestedSymptom> suggestedSymptoms;
  final bool complete;
  final String message;
}

class SuggestedSymptom {
  const SuggestedSymptom({
    required this.id,
    required this.name,
    this.description,
  });

  factory SuggestedSymptom.fromJson(Map<String, dynamic> json) =>
      SuggestedSymptom(
        id: (json['id'] as num).toInt(),
        name: json['name'] as String,
        description: json['description'] as String?,
      );

  final int id;
  final String name;
  final String? description;
}
