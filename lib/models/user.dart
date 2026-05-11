import 'package:json_annotation/json_annotation.dart';

part 'user.g.dart';

@JsonSerializable()
class User {
  const User({
    required this.id,
    required this.username,
    required this.email,
    this.gender,
    this.dateOfBirth,
    this.height,
    this.weight,
    this.bloodType,
    this.allergies,
    this.chronicConditions,
    this.smokingStatus,
    this.activityLevel,
  });

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  final int id;
  final String username;
  final String email;
  final String? gender;
  final DateTime? dateOfBirth;
  final double? height;
  final double? weight;
  final String? bloodType;
  final String? allergies;
  final String? chronicConditions;
  final String? smokingStatus;
  final String? activityLevel;

  Map<String, dynamic> toJson() => _$UserToJson(this);
}

@JsonSerializable()
class AuthToken {
  const AuthToken({required this.token});

  factory AuthToken.fromJson(Map<String, dynamic> json) =>
      _$AuthTokenFromJson(json);

  final String token;

  Map<String, dynamic> toJson() => _$AuthTokenToJson(this);
}
