part of 'cdss_bloc.dart';

abstract class CdssState extends Equatable {
  const CdssState();
  @override
  List<Object?> get props => [];
}

class CdssInitial extends CdssState {
  const CdssInitial();
}

class CdssLoading extends CdssState {
  const CdssLoading();
}

class CdssDiseasesLoaded extends CdssState {
  const CdssDiseasesLoaded({
    required this.diseases,
    required this.page,
    required this.totalPages,
    this.isLoadingMore = false,
  });

  final List<Disease> diseases;
  final int page;
  final int totalPages;
  final bool isLoadingMore;

  bool get hasMore => page < totalPages - 1;

  CdssDiseasesLoaded copyWith({
    List<Disease>? diseases,
    int? page,
    int? totalPages,
    bool? isLoadingMore,
  }) {
    return CdssDiseasesLoaded(
      diseases: diseases ?? this.diseases,
      page: page ?? this.page,
      totalPages: totalPages ?? this.totalPages,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object?> get props => [diseases, page, totalPages, isLoadingMore];
}

class CdssDiseaseLoaded extends CdssState {
  const CdssDiseaseLoaded(this.disease);
  final Disease disease;
  @override
  List<Object?> get props => [disease];
}

class CdssSymptomsLoaded extends CdssState {
  const CdssSymptomsLoaded({
    required this.symptoms,
    required this.page,
    required this.totalPages,
    this.isLoadingMore = false,
  });

  final List<Symptom> symptoms;
  final int page;
  final int totalPages;
  final bool isLoadingMore;

  bool get hasMore => page < totalPages - 1;

  CdssSymptomsLoaded copyWith({
    List<Symptom>? symptoms,
    int? page,
    int? totalPages,
    bool? isLoadingMore,
  }) {
    return CdssSymptomsLoaded(
      symptoms: symptoms ?? this.symptoms,
      page: page ?? this.page,
      totalPages: totalPages ?? this.totalPages,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object?> get props => [symptoms, page, totalPages, isLoadingMore];
}

class CdssSymptomLoaded extends CdssState {
  const CdssSymptomLoaded(this.symptom);
  final Symptom symptom;
  @override
  List<Object?> get props => [symptom];
}

class CdssFailure extends CdssState {
  const CdssFailure(this.message);
  final String message;
  @override
  List<Object?> get props => [message];
}
