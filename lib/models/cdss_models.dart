import 'package:json_annotation/json_annotation.dart';

part 'cdss_models.g.dart';

class PagedResult<T> {
  const PagedResult({
    required this.items,
    required this.page,
    required this.totalPages,
    required this.last,
  });

  final List<T> items;
  final int page;
  final int totalPages;
  final bool last;
}

@JsonSerializable()
class Disease {
  const Disease({
    required this.id,
    required this.name,
    this.description,
    this.createdAt,
  });

  factory Disease.fromJson(Map<String, dynamic> json) =>
      _$DiseaseFromJson(json);

  final int id;
  final String name;
  final String? description;
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;

  Map<String, dynamic> toJson() => _$DiseaseToJson(this);
}

@JsonSerializable()
class Symptom {
  const Symptom({
    required this.id,
    required this.name,
    this.description,
    this.createdAt,
  });

  factory Symptom.fromJson(Map<String, dynamic> json) =>
      _$SymptomFromJson(json);

  final int id;
  final String name;
  final String? description;
  @JsonKey(name: 'created_at')
  final DateTime? createdAt;

  Map<String, dynamic> toJson() => _$SymptomToJson(this);
}
