import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/city.dart';

class WishlistService {
  static const String _storageKey = 'wishlist_cities';

  // =========================
  // GET WISHLIST
  // =========================

  Future<List<Map<String, dynamic>>> getWishlist() async {
    final prefs = await SharedPreferences.getInstance();

    final data = prefs.getStringList(_storageKey) ?? [];

    return data
        .map(
          (item) => jsonDecode(item) as Map<String, dynamic>,
    )
        .toList();
  }

  // =========================
  // CHECK WISHLIST
  // =========================

  Future<bool> isInWishlist(City city) async {
    final wishlist = await getWishlist();

    return wishlist.any(
          (item) =>
      item['name'] == city.name &&
          item['countryCode'] == city.countryCode,
    );
  }

  // =========================
  // ADD TO WISHLIST
  // =========================

  Future<void> addToWishlist(
      City city,
      String countryName,
      ) async {
    final prefs = await SharedPreferences.getInstance();

    final currentWishlist = await getWishlist();

    final alreadyExists = currentWishlist.any(
          (item) =>
      item['name'] == city.name &&
          item['countryCode'] == city.countryCode,
    );

    if (alreadyExists) {
      return;
    }

    final newItem = {
      'name': city.name,
      'countryCode': city.countryCode,
      'countryName': countryName,
      'population': city.population,
      'latitude': city.latitude,
      'longitude': city.longitude,
      'timezone': city.timezone,

      // Travel planning
      'budget': 0,
      'travelDate': '',

      // Travel memory
      'visited': false,
      'rating': 0,
      'photoPath': '',
      'caption': '',
    };

    currentWishlist.add(newItem);

    await _saveWishlist(prefs, currentWishlist);
  }

  Future<void> addCustomDestination({
    required String cityName,
    required String countryName,
    required int budget,
    required String travelDate,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    final currentWishlist = await getWishlist();

    final alreadyExists = currentWishlist.any(
          (item) =>
      item['name']?.toString().toLowerCase() ==
          cityName.toLowerCase() &&
          item['countryName']?.toString().toLowerCase() ==
              countryName.toLowerCase(),
    );

    if (alreadyExists) {
      return;
    }

    final newItem = {
      'name': cityName,
      'countryCode': '',
      'countryName': countryName,

      // Travel planning
      'budget': budget,
      'travelDate': travelDate,

      // Travel memory
      'visited': false,
      'rating': 0,
      'photoPath': '',
      'caption': '',
    };

    currentWishlist.add(newItem);

    await _saveWishlist(prefs, currentWishlist);
  }

  // =========================
  // UPDATE VISITED
  // =========================

  Future<void> updateVisited(
      String cityName,
      String countryCode,
      bool visited,
      ) async {
    final prefs = await SharedPreferences.getInstance();

    final currentWishlist = await getWishlist();

    for (final item in currentWishlist) {
      if (item['name'] == cityName &&
          item['countryCode'] == countryCode) {
        item['visited'] = visited;

        // Kalau belum dikunjungi,
        // rating di-reset.
        if (!visited) {
          item['rating'] = 0;
        }

        break;
      }
    }

    await _saveWishlist(prefs, currentWishlist);
  }

  // =========================
  // UPDATE RATING
  // =========================

  Future<void> updateRating(
      String cityName,
      String countryCode,
      int rating,
      ) async {
    final prefs = await SharedPreferences.getInstance();

    final currentWishlist = await getWishlist();

    for (final item in currentWishlist) {
      if (item['name'] == cityName &&
          item['countryCode'] == countryCode) {
        item['rating'] = rating;
        break;
      }
    }

    await _saveWishlist(prefs, currentWishlist);
  }

  // =========================
  // UPDATE PHOTO
  // =========================

  Future<void> updatePhoto(
      String cityName,
      String countryCode,
      String photoPath,
      ) async {
    final prefs = await SharedPreferences.getInstance();

    final currentWishlist = await getWishlist();

    for (final item in currentWishlist) {
      if (item['name'] == cityName &&
          item['countryCode'] == countryCode) {
        item['photoPath'] = photoPath;
        break;
      }
    }

    await _saveWishlist(prefs, currentWishlist);
  }

  // =========================
  // UPDATE CAPTION
  // =========================

  Future<void> updateCaption(
      String cityName,
      String countryCode,
      String caption,
      ) async {
    final prefs = await SharedPreferences.getInstance();

    final currentWishlist = await getWishlist();

    for (final item in currentWishlist) {
      if (item['name'] == cityName &&
          item['countryCode'] == countryCode) {
        item['caption'] = caption;
        break;
      }
    }

    await _saveWishlist(prefs, currentWishlist);
  }

  // =========================
  // REMOVE WISHLIST
  // =========================

  Future<void> removeFromWishlistByName(
      String cityName,
      String countryCode,
      ) async {
    final prefs = await SharedPreferences.getInstance();

    final currentWishlist = await getWishlist();

    currentWishlist.removeWhere(
          (item) =>
      item['name'] == cityName &&
          item['countryCode'] == countryCode,
    );

    await _saveWishlist(prefs, currentWishlist);
  }

  // =========================
  // REMOVE BY CITY OBJECT
  // =========================

  Future<void> removeFromWishlist(City city) async {
    await removeFromWishlistByName(
      city.name,
      city.countryCode,
    );
  }

  // =========================
  // SAVE DATA
  // =========================

  Future<void> _saveWishlist(
      SharedPreferences prefs,
      List<Map<String, dynamic>> wishlist,
      ) async {
    final encodedData = wishlist
        .map((item) => jsonEncode(item))
        .toList();

    await prefs.setStringList(
      _storageKey,
      encodedData,
    );
  }
}