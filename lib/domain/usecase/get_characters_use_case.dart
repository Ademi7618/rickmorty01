import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:rickmorty01/core/error/failure.dart';
import 'package:rickmorty01/data/model/rick_model.dart';
import 'package:rickmorty01/domain/repos1/rick_repository%20.dart';
import 'package:rickmorty01/domain/usecase/usecase.dart';

@LazySingleton()
class GetCharactersUseCase implements UseCase<RickModel, NoParam> {
  final RickRepository repository;

  GetCharactersUseCase(this.repository);

  @override
  Future<Either<Failure, RickModel>> call(NoParam params) async {
    return repository.getCharacters();
  }
}

class NoParam {}