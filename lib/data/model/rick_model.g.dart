// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rick_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RickModel _$RickModelFromJson(Map<String, dynamic> json) => RickModel(
      results: (json['results'] as List<dynamic>)
          .map((e) => RickResults.fromJson(e as Map<String, dynamic>))
          .toList(),
      info: RickInfo.fromJson(json['info'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RickModelToJson(RickModel instance) => <String, dynamic>{
      'info': instance.info,
      'results': instance.results,
    };

RickResults _$RickResultsFromJson(Map<String, dynamic> json) => RickResults(
      (json['id'] as num).toInt(),
      json['name'] as String,
      json['image'] as String,
      json['gender'] as String,
    );

Map<String, dynamic> _$RickResultsToJson(RickResults instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'image': instance.image,
      'gender': instance.gender,
    };
