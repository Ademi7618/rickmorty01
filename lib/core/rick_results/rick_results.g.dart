// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rick_results.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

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
