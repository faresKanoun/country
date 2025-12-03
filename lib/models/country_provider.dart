import 'dart:convert';
import 'package:flutter/foundation.dart';
import '../services/country_service.dart';
import '../services/local_storage_service.dart';
import 'country.dart';

enum LoadingStatus { initial, loading, loaded, error }

enum SortCriteria { nameAsc, populationDesc, populationAsc, none }

class CountryProvider extends ChangeNotifier {
  final CountryService _countryService = CountryService();
  final LocalStorageService _storageService = LocalStorageService();

  List<Country> _countries = [];
  List<String> favoriteNames = [];

  LoadingStatus status = LoadingStatus.initial;
  String? errorMessage = "";
  String searchTerm = "";
  SortCriteria sortCriteria = SortCriteria.none;

  Future<void> fetchCountries() async {
    try {
      status = LoadingStatus.loading;
      notifyListeners();

      final data = await _countryService.getCountries();

      // optimise (anti-lag)
      final parsed = await compute(parseCountryList, data);

      _countries = parsed;
      status = LoadingStatus.loaded;
      notifyListeners();
    } catch (e) {
      status = LoadingStatus.error;
      errorMessage = e.toString();
      notifyListeners();
    }
  }

  // parsing in background isolate (avoid Skipped frames)
  static List<Country> parseCountryList(String jsonRaw) {
    final list = jsonDecode(jsonRaw) as List;
    return list.map((e) => Country.fromJson(e)).toList();
  }

  // FAVORIS
  Future<void> loadFavorites() async {
    favoriteNames = await _storageService.loadFavorites();
    notifyListeners();
  }

  Future<void> toggleFavorite(String name) async {
    if (favoriteNames.contains(name)) {
      favoriteNames.remove(name);
    } else {
      favoriteNames.add(name);
    }

    _storageService.saveFavorites(favoriteNames);
    notifyListeners();
  }

  void setSearchTerm(String term) {
    searchTerm = term;
    notifyListeners();
  }

  void setSortCriteria(SortCriteria criteria) {
    sortCriteria = criteria;
    notifyListeners();
  }

  List<Country> get filteredAndSortedCountries {
    var list = _countries.where((country) {
      return country.name.toLowerCase().contains(searchTerm.toLowerCase()) ||
          country.capital.toLowerCase().contains(searchTerm.toLowerCase());
    }).toList();

    switch (sortCriteria) {
      case SortCriteria.nameAsc:
        list.sort((a, b) => a.name.compareTo(b.name));
        break;
      case SortCriteria.populationDesc:
        list.sort((a, b) => b.population.compareTo(a.population));
        break;
      case SortCriteria.populationAsc:
        list.sort((a, b) => a.population.compareTo(b.population));
        break;
      default:
        break;
    }

    return list;
  }
}
