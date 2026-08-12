import 'package:weather_app/features/search/data/models/coordinates_model.dart';

class WeatherModel {
  final int id;
  final CoordinatesModel coordinates;
  final String url, name, region, country;

  WeatherModel({required this.id, required this.url, required this.name, required this.region, required this.country, required this.coordinates});

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      id: json["id"],
      url: json["url"],
      name: json["name"],
      region: json["region"],
      country: json["country"],
      coordinates: CoordinatesModel(lat: json["lat"], lon: json["lon"]),
    );
  }
}
