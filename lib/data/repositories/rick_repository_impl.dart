import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:rickmorty01/core/error/failure.dart';
import 'package:rickmorty01/data/datasouras/api_services.dart';
import 'package:rickmorty01/data/model/rick_model.dart';
import 'package:rickmorty01/domain/repos1/rick_repository%20.dart';

@LazySingleton(as: RickRepository)
class RickRepositoryImpl implements RickRepository {
  final ApiServices apiServices;

  RickRepositoryImpl(this.apiServices);

  @override
  Future<Either<Failure, RickModel>> getCharacters({String? url}) async {
    try {
      final list = await apiServices.getCharacters(url: url);
      return Right(list);
    } on DioException catch (e) {
      final message = e.response?.data is Map<String, dynamic>
          ? e.response?.data['message']
          : "Server error";

      return Left(ServerFailure(message: message ?? "Server error"));
    } catch (e) {
      return Left(UnimplementedFailure(message: e.toString()));
    }
  }

  @override
  Future<Either<Failure, RickResults>> getCharacterDetail(int id) async {
    try {
      final character = await apiServices.getDetailCharacters(id);
      return Right(character);
    } on DioException catch (e) {
      final message = e.response?.data is Map<String, dynamic>
          ? e.response?.data['message']
          : "Server error";

      return Left(ServerFailure(message: message ?? "Server error"));
    } catch (e) {
      return Left(UnimplementedFailure(message: e.toString()));
    }
  }
}