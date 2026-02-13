import 'package:flutter_pokemon_api/models/results_model.dart';

class PokeModel {
  final int count;
  final String urlNext;
  final String? urlPrevious;
  final List<ResultsModel> results;

  PokeModel({
    required this.count,
    required this.urlNext,
    this.urlPrevious,
    required this.results,
  });

  factory PokeModel.fromJson(Map<String, dynamic> json) {
    return PokeModel(
      count: json['count'],
      urlNext: json['urlNext'],
      urlPrevious: json['previous'] ?? 'Sem página anterior',
      results: json['results'],
    );
  }
}
