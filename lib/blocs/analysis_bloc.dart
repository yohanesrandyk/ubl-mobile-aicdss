import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/analysis_models.dart';
import '../models/cdss_models.dart';
import '../services/analysis_service.dart';

part 'analysis_event.dart';
part 'analysis_state.dart';

class AnalysisBloc extends Bloc<AnalysisEvent, AnalysisState> {
  AnalysisBloc(this._service) : super(const AnalysisInitial()) {
    on<AnalysisStartSession>(_onStartSession);
    on<AnalysisSubmitTurn>(_onSubmitTurn);
    on<AnalysisCompleteSession>(_onCompleteSession);
    on<AnalysisQuickRun>(_onQuickRun);
    on<AnalysisHistoryLoad>(_onHistoryLoad);
    on<AnalysisHistoryDelete>(_onHistoryDelete);
    on<AnalysisReset>((_, emit) => emit(const AnalysisInitial()));
  }

  final AnalysisService _service;

  Future<void> _onStartSession(
    AnalysisStartSession event,
    Emitter<AnalysisState> emit,
  ) async {
    emit(const AnalysisSessionStarting());
    try {
      final results = await Future.wait([
        _service.startSession(),
        _service.getSymptoms(),
      ]);
      final session = results[0] as AnalysisSession;
      final symptoms = results[1] as List<Symptom>;
      emit(AnalysisSelectingSymptoms(
        sessionId: session.id,
        symptoms: symptoms,
      ));
    } catch (e) {
      emit(AnalysisFailure(e.toString()));
    }
  }

  Future<void> _onSubmitTurn(
    AnalysisSubmitTurn event,
    Emitter<AnalysisState> emit,
  ) async {
    final sessionId = _currentSessionId();
    if (sessionId == null) return;

    emit(AnalysisSubmittingTurn(sessionId: sessionId));
    try {
      final turn = await _service.submitTurn(sessionId, event.symptomIds);
      if (turn.complete) {
        emit(AnalysisCompleting(sessionId: turn.sessionId));
        emit(AnalysisDone(await _service.completeSession(turn.sessionId)));
      } else {
        emit(AnalysisTurnResult(
          sessionId: turn.sessionId,
          turnNumber: turn.turnNumber,
          accumulatedSymptomIds: turn.accumulatedSymptomIds,
          candidateDiseases: turn.candidateDiseases,
          suggestedSymptoms: turn.suggestedSymptoms,
          message: turn.message,
        ));
      }
    } catch (e) {
      emit(AnalysisFailure(e.toString()));
    }
  }

  Future<void> _onCompleteSession(
    AnalysisCompleteSession event,
    Emitter<AnalysisState> emit,
  ) async {
    final sessionId = _currentSessionId();
    if (sessionId == null) return;

    emit(AnalysisCompleting(sessionId: sessionId));
    try {
      emit(AnalysisDone(await _service.completeSession(sessionId)));
    } catch (e) {
      emit(AnalysisFailure(e.toString()));
    }
  }

  Future<void> _onQuickRun(
    AnalysisQuickRun event,
    Emitter<AnalysisState> emit,
  ) async {
    emit(const AnalysisSessionStarting());
    try {
      final session = await _service.startSession();
      emit(AnalysisSubmittingTurn(sessionId: session.id));
      final turn = await _service.submitTurn(session.id, event.symptomIds);
      if (turn.complete) {
        emit(AnalysisCompleting(sessionId: turn.sessionId));
        emit(AnalysisDone(await _service.completeSession(turn.sessionId)));
      } else {
        emit(AnalysisTurnResult(
          sessionId: turn.sessionId,
          turnNumber: turn.turnNumber,
          accumulatedSymptomIds: turn.accumulatedSymptomIds,
          candidateDiseases: turn.candidateDiseases,
          suggestedSymptoms: turn.suggestedSymptoms,
          message: turn.message,
        ));
      }
    } catch (e) {
      emit(AnalysisFailure(e.toString()));
    }
  }

  Future<void> _onHistoryLoad(
    AnalysisHistoryLoad event,
    Emitter<AnalysisState> emit,
  ) async {
    emit(const AnalysisHistoryLoading());
    try {
      emit(AnalysisHistoryLoaded(await _service.getHistory()));
    } catch (e) {
      emit(AnalysisFailure(e.toString()));
    }
  }

  Future<void> _onHistoryDelete(
    AnalysisHistoryDelete event,
    Emitter<AnalysisState> emit,
  ) async {
    final current = state;
    final currentList = current is AnalysisHistoryLoaded
        ? current.history
        : current is AnalysisHistoryDeleted
            ? current.history
            : <UserAnalysis>[];
    final optimistic = currentList.where((a) => a.id != event.id).toList();
    emit(AnalysisHistoryDeleted(optimistic));
    try {
      await _service.deleteHistory(event.id);
    } catch (e) {
      emit(AnalysisHistoryLoaded(currentList));
      emit(AnalysisFailure(e.toString()));
    }
  }

  int? _currentSessionId() {
    final s = state;
    if (s is AnalysisSelectingSymptoms) return s.sessionId;
    if (s is AnalysisTurnResult) return s.sessionId;
    if (s is AnalysisSubmittingTurn) return s.sessionId;
    if (s is AnalysisCompleting) return s.sessionId;
    return null;
  }
}
