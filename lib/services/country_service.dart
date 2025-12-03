import 'package:http/http.dart' as http;

class CountryService {
  Future<String> getCountries() async {
    final url = Uri.parse('https://www.apicountries.com/countries');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return response.body;
    } else {
      throw Exception("Erreur API");
    }
  }
}
