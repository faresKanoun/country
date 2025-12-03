import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/country.dart';
import '../models/country_provider.dart';
import 'country_detail_screen.dart';

class CountryListScreen extends StatefulWidget {
  const CountryListScreen({super.key});

  @override
  State<CountryListScreen> createState() => _CountryListScreenState();
}

class _CountryListScreenState extends State<CountryListScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<CountryProvider>(context, listen: false);
      provider.fetchCountries();
      provider.loadFavorites();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Country Explorer')),
      body: Consumer<CountryProvider>(
        builder: (context, provider, child) {
          if (provider.status == LoadingStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.status == LoadingStatus.error) {
            return Center(child: Text(provider.errorMessage ?? 'Erreur'));
          }

          final list = provider.filteredAndSortedCountries;

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: TextField(
                  controller: _searchController,
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.search),
                    hintText: 'Rechercher...',
                  ),
                  onChanged: provider.setSearchTerm,
                ),
              ),

              Expanded(
                child: ListView.separated(
                  itemCount: list.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (context, index) {
                    final Country c = list[index];
                    final isFavorite = provider.favoriteNames.contains(c.name);

                    return ListTile(
                      leading: Text(
                        c.flagEmoji,
                        style: const TextStyle(fontSize: 28),
                      ),
                      title: Text(c.name),
                      subtitle: Text('${c.capital} • ${c.formattedPopulation}'),
                      trailing: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: isFavorite ? Colors.red : null,
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => CountryDetailScreen(country: c),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
