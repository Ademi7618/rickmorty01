import 'package:dartz/dartz.dart';
import 'package:rickmorty01/core/error/failure.dart';
import 'package:rickmorty01/data/model/rick_model.dart';

abstract class RickRepository {
  Future<Either<Failure, RickModel>> getCharacters({String? url});
  Future<Either<Failure, RickResults>> getCharacterDetail(int id);
}