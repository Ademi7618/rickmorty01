import 'package:dio/dio.dart';
import 'package:rickmorty01/data/model/rick_model.dart';

class Repository {
  final Dio dio = Dio();

  Future<RickModel> getCharacters() async {
    final response = await dio.get(
      "https://rickandmortyapi.com/api/character",
    );
    final data = RickModel.fromJson(response.data as Map<String, dynamic>);
    return data;
  }

  Future<RickResults> getDetailCharacters(int id) async {
    final response = await dio.get(
      "https://rickandmortyapi.com/api/character/$id",
    );
    final data = RickResults.fromJson(response.data as Map<String, dynamic>);
    return data;
  }
}