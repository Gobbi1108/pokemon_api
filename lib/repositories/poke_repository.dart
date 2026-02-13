import 'package:dio/dio.dart';
import 'package:flutter_pokemon_api/models/poke_model.dart';

class PokeRepository {
  final Dio _dio = Dio(BaseOptions(baseUrl: 'https://pokeapi.co/api/v2'));

  Future<PokeModel> fetchPoke() async {
    try {
      final response = await _dio.get('/pokemon');

      if(response.statusCode == 200) {
        dynamic data = response.data;
        return data.map((json) => PokeModel.fromJson(json));
      } else {
        throw Exception('Erro ao carregar pokemons');
      }
    } catch (e) {
      throw Exception('Falha na requisição: $e');
    }
  }
}