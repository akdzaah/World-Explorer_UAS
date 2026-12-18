import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/city.dart';

class CityApiService {
  static const String _baseUrl = 'https://countries.dev';

  Future<List<City>> getCities({
    required String countryCode,
    String searchQuery = '',
    int limit = 100,
  }) async {
    final queryParameters = <String, String>{
      'country': countryCode,
      'limit': limit.toString(),
    };

    if (searchQuery.trim().isNotEmpty) {
      queryParameters['q'] = searchQuery.trim();
    }

    final uri = Uri.parse(
      '$_baseUrl/cities',
    ).replace(
      queryParameters: queryParameters,
    );

    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Gagal mengambil daftar kota.');
    }

    final data = jsonDecode(response.body);

    if (data is! List) {
      throw Exception('Format data kota tidak sesuai.');
    }

    return data
        .whereType<Map<String, dynamic>>()
        .map((json) => City.fromJson(json))
        .toList();
  }

  Future<List<City>> searchCities({
    required String countryCode,
    required String query,
  }) async {
    return getCities(
      countryCode: countryCode,
      searchQuery: query,
      limit: 100,
    );
  }
  Future<List<City>> getCitiesByCountry(
      String countryCode, {
        int limit = 100,
      }) async {
    return getCities(
      countryCode: countryCode,
      limit: limit,
    );
  }
}