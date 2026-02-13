class ResultsModel {
  final String name;
  final String url;

  ResultsModel({required this.name, required this.url});

  factory ResultsModel.fromJson(Map<String, dynamic> json) {
    return ResultsModel(name: json['name'], url: json['url']);
  }

}