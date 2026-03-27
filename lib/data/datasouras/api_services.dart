import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:rickmorty01/data/model/rick_model.dart';

@Injectable()
class ApiServices {
  final Dio dio = Dio();

  Future<RickModel> getCharacters({String? url}) async {
    final response = await dio.get(
      url ?? "https://rickandmortyapi.com/api/character",
    );
    return RickModel.fromJson(response.data as Map<String, dynamic>);
  }

  Future<RickResults> getDetailCharacters(int id) async {
    final response = await dio.get(
      "https://rickandmortyapi.com/api/character/$id",
    );
    return RickResults.fromJson(response.data as Map<String, dynamic>);
  }
}