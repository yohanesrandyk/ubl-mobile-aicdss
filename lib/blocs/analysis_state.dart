part of 'analysis_bloc.dart';

abstract class AnalysisState extends Equatable {
  const AnalysisState();
  @override
  List<Object?> get props => [];
}

class AnalysisInitial extends AnalysisState {
  const AnalysisInitial();
}

class AnalysisSessionStarting extends AnalysisState {
  const AnalysisSessionStarting();
}

/// Session started; user is selecting initial symptoms from the full list.
class AnalysisSelectingSymptoms extends AnalysisState {
  const AnalysisSelectingSymptoms({
    required this.sessionId,
    required this.symptoms,
  });
  final int sessionId;
  final List<Symptom> symptoms;
  @override
  List<Object?> get props => [sessionId, symptoms];
}

/// A turn is being submitted.
class AnalysisSubmittingTurn extends AnalysisState {
  const AnalysisSubmittingTurn({required this.sessionId});
  final int sessionId;
  @override
  List<Object?> get props => [sessionId];
}

/// Turn completed; showing candidates + suggestions for the next turn.
class AnalysisTurnResult extends AnalysisState {
  const AnalysisTurnResult({
    required this.sessionId,
    required this.turnNumber,
    required this.accumulatedSymptomIds,
    required this.candidateDiseases,
    required this.suggestedSymptoms,
    required this.message,
  });
  final int sessionId;
  final int turnNumber;
  final List<int> accumulatedSymptomIds;
  final List<DiagnosisResult> candidateDiseases;
  final List<SuggestedSymptom> suggestedSymptoms;
  final String message;
  @override
  List<Object?> get props => [
        sessionId,
        turnNumber,
        accumulatedSymptomIds,
        candidateDiseases,
        suggestedSymptoms,
        message,
      ];
}

/// Completing (POST /complete) in progress.
class AnalysisCompleting extends AnalysisState {
  const AnalysisCompleting({required this.sessionId});
  final int sessionId;
  @override
  List<Object?> get props => [sessionId];
}

class AnalysisDone extends AnalysisState {
  const AnalysisDone(this.result);
  final UserAnalysis result;
  @override
  List<Object?> get props => [result];
}

class AnalysisHistoryLoading extends AnalysisState {
  const AnalysisHistoryLoading();
}

class AnalysisHistoryLoaded extends AnalysisState {
  const AnalysisHistoryLoaded(this.history);
  final List<UserAnalysis> history;
  @override
  List<Object?> get props => [history];
}

class AnalysisHistoryDeleted extends AnalysisState {
  const AnalysisHistoryDeleted(this.history);
  final List<UserAnalysis> history;
  @override
  List<Object?> get props => [history];
}

class AnalysisFailure extends AnalysisState {
  const AnalysisFailure(this.message);
  final String message;
  @override
  List<Object?> get props => [message];
}
