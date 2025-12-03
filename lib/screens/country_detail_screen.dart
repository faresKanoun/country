import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/country.dart';
import '../models/country_provider.dart';

class CountryDetailScreen extends StatelessWidget {
  final Country country;

  const CountryDetailScreen({required this.country, super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<CountryProvider>(
      builder: (context, provider, child) {
        final isFavorite = provider.favoriteNames.contains(country.name);

        return Scaffold(
          appBar: AppBar(
            title: Text(country.name),
            actions: [
              IconButton(
                icon: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: isFavorite ? Colors.red : null,
                ),
                onPressed: () => provider.toggleFavorite(country.name),
              ),
            ],
          ),

          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Hero(
                    tag: 'flag-${country.name}',
                    child: Text(
                      country.flagEmoji,
                      style: const TextStyle(fontSize: 120),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                _info('Capitale', country.capital),
                _info('Région', country.region),
                _info('Population', country.formattedPopulation),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _info(String title, String value) {
    return Card(
      child: ListTile(title: Text(title), subtitle: Text(value)),
    );
  }
}
