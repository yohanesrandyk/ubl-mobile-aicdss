part of 'cdss_bloc.dart';

abstract class CdssEvent extends Equatable {
  const CdssEvent();
  @override
  List<Object?> get props => [];
}

class CdssDiseasesRequested extends CdssEvent {
  const CdssDiseasesRequested();
}

class CdssDiseaseRequested extends CdssEvent {
  const CdssDiseaseRequested(this.id);
  final int id;
  @override
  List<Object?> get props => [id];
}

class CdssDiseasesNextPageRequested extends CdssEvent {
  const CdssDiseasesNextPageRequested();
}

class CdssSymptomsRequested extends CdssEvent {
  const CdssSymptomsRequested();
}

class CdssSymptomsNextPageRequested extends CdssEvent {
  const CdssSymptomsNextPageRequested();
}

class CdssSymptomRequested extends CdssEvent {
  const CdssSymptomRequested(this.id);
  final int id;
  @override
  List<Object?> get props => [id];
}

class CdssReset extends CdssEvent {
  const CdssReset();
}
