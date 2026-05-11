import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/cdss_models.dart';
import '../services/cdss_service.dart';

part 'cdss_event.dart';
part 'cdss_state.dart';

class CdssBloc extends Bloc<CdssEvent, CdssState> {
  CdssBloc(this._cdssService) : super(const CdssInitial()) {
    on<CdssDiseasesRequested>(_onDiseasesRequested);
    on<CdssDiseasesNextPageRequested>(_onDiseasesNextPage);
    on<CdssDiseaseRequested>(_onDiseaseRequested);
    on<CdssSymptomsRequested>(_onSymptomsRequested);
    on<CdssSymptomsNextPageRequested>(_onSymptomsNextPage);
    on<CdssSymptomRequested>(_onSymptomRequested);
    on<CdssReset>(_onReset);
  }

  final CdssService _cdssService;

  Future<void> _onDiseasesRequested(
    CdssDiseasesRequested event,
    Emitter<CdssState> emit,
  ) async {
    emit(const CdssLoading());
    try {
      final result = await _cdssService.getDiseases();
      emit(CdssDiseasesLoaded(
        diseases: result.items,
        page: result.page,
        totalPages: result.totalPages,
      ));
    } catch (e) {
      emit(CdssFailure(e.toString()));
    }
  }

  Future<void> _onDiseasesNextPage(
    CdssDiseasesNextPageRequested event,
    Emitter<CdssState> emit,
  ) async {
    if (state is! CdssDiseasesLoaded) return;
    final current = state as CdssDiseasesLoaded;
    if (!current.hasMore || current.isLoadingMore) return;

    emit(current.copyWith(isLoadingMore: true));
    try {
      final result = await _cdssService.getDiseases(page: current.page + 1);
      emit(CdssDiseasesLoaded(
        diseases: [...current.diseases, ...result.items],
        page: result.page,
        totalPages: result.totalPages,
      ));
    } catch (e) {
      emit(current.copyWith(isLoadingMore: false));
    }
  }

  Future<void> _onDiseaseRequested(
    CdssDiseaseRequested event,
    Emitter<CdssState> emit,
  ) async {
    emit(const CdssLoading());
    try {
      emit(CdssDiseaseLoaded(await _cdssService.getDisease(event.id)));
    } catch (e) {
      emit(CdssFailure(e.toString()));
    }
  }

  Future<void> _onSymptomsRequested(
    CdssSymptomsRequested event,
    Emitter<CdssState> emit,
  ) async {
    emit(const CdssLoading());
    try {
      final result = await _cdssService.getSymptoms();
      emit(CdssSymptomsLoaded(
        symptoms: result.items,
        page: result.page,
        totalPages: result.totalPages,
      ));
    } catch (e) {
      emit(CdssFailure(e.toString()));
    }
  }

  Future<void> _onSymptomsNextPage(
    CdssSymptomsNextPageRequested event,
    Emitter<CdssState> emit,
  ) async {
    if (state is! CdssSymptomsLoaded) return;
    final current = state as CdssSymptomsLoaded;
    if (!current.hasMore || current.isLoadingMore) return;

    emit(current.copyWith(isLoadingMore: true));
    try {
      final result = await _cdssService.getSymptoms(page: current.page + 1);
      emit(CdssSymptomsLoaded(
        symptoms: [...current.symptoms, ...result.items],
        page: result.page,
        totalPages: result.totalPages,
      ));
    } catch (e) {
      emit(current.copyWith(isLoadingMore: false));
    }
  }

  Future<void> _onSymptomRequested(
    CdssSymptomRequested event,
    Emitter<CdssState> emit,
  ) async {
    emit(const CdssLoading());
    try {
      emit(CdssSymptomLoaded(await _cdssService.getSymptom(event.id)));
    } catch (e) {
      emit(CdssFailure(e.toString()));
    }
  }

  void _onReset(CdssReset event, Emitter<CdssState> emit) {
    emit(const CdssInitial());
  }
}
