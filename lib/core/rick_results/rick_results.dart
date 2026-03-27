import 'package:json_annotation/json_annotation.dart';

part 'rick_results.g.dart';

@JsonSerializable()
class RickResults {
  final int id;
  final String name;
  final String image;
  final String gender;

  RickResults(
    this.id,
    this.name,
    this.image,
    this.gender,
  );

  factory RickResults.fromJson(Map<String, dynamic> json) =>
      _$RickResultsFromJson(json);

  Map<String, dynamic> toJson() => _$RickResultsToJson(this);
}