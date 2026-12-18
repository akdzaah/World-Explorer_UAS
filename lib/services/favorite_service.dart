import 'package:shared_preferences/shared_preferences.dart';

class FavoriteService {
  static const String _favoriteKey = 'favorite_countries';

  Future<List<String>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getStringList(_favoriteKey) ?? [];
  }

  Future<bool> isFavorite(String countryCode) async {
    final favorites = await getFavorites();

    return favorites.contains(countryCode);
  }

  Future<void> addFavorite(String countryCode) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = prefs.getStringList(_favoriteKey) ?? [];

    if (!favorites.contains(countryCode)) {
      favorites.add(countryCode);
      await prefs.setStringList(_favoriteKey, favorites);
    }
  }

  Future<void> removeFavorite(String countryCode) async {
    final prefs = await SharedPreferences.getInstance();
    final favorites = prefs.getStringList(_favoriteKey) ?? [];

    favorites.remove(countryCode);
    await prefs.setStringList(_favoriteKey, favorites);
  }

  Future<void> toggleFavorite(String countryCode) async {
    final isFav = await isFavorite(countryCode);

    if (isFav) {
      await removeFavorite(countryCode);
    } else {
      await addFavorite(countryCode);
    }
  }
}