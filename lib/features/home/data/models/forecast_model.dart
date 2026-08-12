class ForecastModel {
  final num maxTempC, minTempC, avgTempC;
  final String date, country, cityName, conditionText, conditionIconUrl;

  ForecastModel({
    required this.date,
    required this.country,
    required this.maxTempC,
    required this.minTempC,
    required this.avgTempC,
    required this.cityName,
    required this.conditionText,
    required this.conditionIconUrl,
  });

  factory ForecastModel.fromJson(Map<String, dynamic> json, int dayIndex) {
    return ForecastModel(
      cityName: json["location"]["name"],
      country: json["location"]["country"],
      date: json["forecast"]["forecastday"][dayIndex]["date"],
      maxTempC: json["forecast"]["forecastday"][dayIndex]["day"]["maxtemp_c"],
      minTempC: json["forecast"]["forecastday"][dayIndex]["day"]["mintemp_c"],
      avgTempC: json["forecast"]["forecastday"][dayIndex]["day"]["avgtemp_c"],
      conditionText: json["forecast"]["forecastday"][dayIndex]["day"]["condition"]["text"],
      conditionIconUrl: "${json["forecast"]["forecastday"][dayIndex]["day"]["condition"]["icon"]}",
    );
  }
}
