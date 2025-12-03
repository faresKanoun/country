import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  Future<void> saveFavorites(List<String> favs) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('favorites', favs);
  }

  Future<List<String>> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList('favorites') ?? [];
  }
}
