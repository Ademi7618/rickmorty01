import 'package:json_annotation/json_annotation.dart';
import 'package:rickmorty01/data/info/rick_info.dart';

part 'rick_model.g.dart';

@JsonSerializable()
class RickModel {
  final RickInfo info ;          
  final List<RickResults> results;

  RickModel({required this.results, required this.info});

  factory RickModel.fromJson(Map<String, dynamic> json) =>
      _$RickModelFromJson(json);

  Map<String, dynamic> toJson() => _$RickModelToJson(this);
}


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
