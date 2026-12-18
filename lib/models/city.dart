
class City {
  final int geonameId;
  final String name;
  final String countryCode;
  final int population;
  final double latitude;
  final double longitude;
  final String timezone;

  const City({
    required this.geonameId,
    required this.name,
    required this.countryCode,
    required this.population,
    required this.latitude,
    required this.longitude,
    required this.timezone,
  });

  factory City.fromJson(Map<String, dynamic> json) {
    final populationValue = json['population'];
    final latitudeValue = json['latitude'];
    final longitudeValue = json['longitude'];
    final geonameIdValue = json['geonameId'];

    return City(
      geonameId: geonameIdValue is num
          ? geonameIdValue.toInt()
          : int.tryParse('$geonameIdValue') ?? 0,
      name: (json['name'] ?? 'Tidak diketahui').toString(),
      countryCode: (json['countryCode'] ??
          json['country_code'] ??
          json['country'] ??
          '')
          .toString(),
      population: populationValue is num
          ? populationValue.toInt()
          : int.tryParse('$populationValue') ?? 0,
      latitude: latitudeValue is num
          ? latitudeValue.toDouble()
          : double.tryParse('$latitudeValue') ?? 0,
      longitude: longitudeValue is num
          ? longitudeValue.toDouble()
          : double.tryParse('$longitudeValue') ?? 0,
      timezone: (json['timezone'] ?? 'Tidak diketahui').toString(),
    );
  }
}
