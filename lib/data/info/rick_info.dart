import 'package:json_annotation/json_annotation.dart';

part 'rick_info.g.dart';

@JsonSerializable()
class RickInfo {
  final String? next;

  RickInfo({this.next});

  factory RickInfo.fromJson(Map<String, dynamic> json) =>
      _$RickInfoFromJson(json);

  Map<String, dynamic> toJson() => _$RickInfoToJson(this);
}