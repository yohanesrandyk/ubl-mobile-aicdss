part of 'analysis_bloc.dart';

abstract class AnalysisEvent extends Equatable {
  const AnalysisEvent();
  @override
  List<Object> get props => [];
}

class AnalysisStartSession extends AnalysisEvent {
  const AnalysisStartSession();
}

class AnalysisSubmitTurn extends AnalysisEvent {
  const AnalysisSubmitTurn(this.symptomIds);
  final List<int> symptomIds;
  @override
  List<Object> get props => [symptomIds];
}

class AnalysisCompleteSession extends AnalysisEvent {
  const AnalysisCompleteSession();
}

/// Re-runs previous symptomIds: starts session + submits first turn in one go.
class AnalysisQuickRun extends AnalysisEvent {
  const AnalysisQuickRun(this.symptomIds);
  final List<int> symptomIds;
  @override
  List<Object> get props => [symptomIds];
}

class AnalysisHistoryLoad extends AnalysisEvent {
  const AnalysisHistoryLoad();
}

class AnalysisHistoryDelete extends AnalysisEvent {
  const AnalysisHistoryDelete(this.id);
  final int id;
  @override
  List<Object> get props => [id];
}

class AnalysisReset extends AnalysisEvent {
  const AnalysisReset();
}
