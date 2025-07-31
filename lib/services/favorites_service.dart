import 'package:shared_preferences/shared_preferences.dart';

class FavoritesService {
  static const String _favoritesKey = 'favorite_facts';
  
  // Save favorite fact IDs to SharedPreferences
  static Future<void> saveFavorites(List<String> favoriteIds) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_favoritesKey, favoriteIds);
  }
  
  // Load favorite fact IDs from SharedPreferences
  static Future<List<String>> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_favoritesKey) ?? [];
  }
  
  // Add a fact to favorites
  static Future<void> addToFavorites(String factId) async {
    final favorites = await loadFavorites();
    if (!favorites.contains(factId)) {
      favorites.add(factId);
      await saveFavorites(favorites);
    }
  }
  
  // Remove a fact from favorites
  static Future<void> removeFromFavorites(String factId) async {
    final favorites = await loadFavorites();
    favorites.remove(factId);
    await saveFavorites(favorites);
  }
  
  // Check if a fact is favorited
  static Future<bool> isFavorite(String factId) async {
    final favorites = await loadFavorites();
    return favorites.contains(factId);
  }
}