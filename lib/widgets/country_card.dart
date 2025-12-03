import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/country.dart';
import '../models/country_provider.dart';
import '../screens/country_detail_screen.dart';

class CountryCard extends StatelessWidget {
  final Country country;

  const CountryCard({required this.country, super.key});

  @override
  Widget build(BuildContext context) {
    // NV-01 & BON-05: Utiliser InkWell pour le tap et l'effet visuel
    return InkWell(
      // Définit les coins arrondis pour que l'effet ripple corresponde à la Card
      borderRadius: BorderRadius.circular(15),
      onTap: () {
        // NV-01: Navigation vers les détails
        // Utilise MaterialPageRoute simple pour la démonstration de base
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CountryDetailScreen(country: country),
          ),
        );
      },
      child: Card(
        elevation: 6, // BON-07: Ombre plus prononcée pour un look raffiné
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Column(
          children: <Widget>[
            // BON-07: Utilisation de Hero pour une animation fluide du drapeau
            // Le tag doit être unique (ici, 'flag-' + nom du pays)
            Hero(
              tag: 'flag-${country.name}',
              child: Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Text(
                  country.flagEmoji,
                  style: const TextStyle(fontSize: 60),
                  textAlign: TextAlign.center,
                ),
              ),
            ),

            // Nom du pays
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              child: Text(
                country.name,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),

            // Ligne de détails et icône de favoris
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 8.0,
                vertical: 4.0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Capitale
                  Flexible(
                    child: Text(
                      'Capitale: ${country.capital}',
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),

                  // BON-02: Icône de favori
                  // Consumer écoute CountryProvider pour mettre à jour l'icône
                  Consumer<CountryProvider>(
                    builder: (context, provider, child) {
                      // Vérifie si le nom du pays est dans la liste des favoris
                      final isFavorite = provider.favoriteNames.contains(
                        country.name,
                      );

                      return IconButton(
                        icon: Icon(
                          // Choix de l'icône selon l'état de favori
                          isFavorite ? Icons.favorite : Icons.favorite_border,
                          // Couleur rouge si favori, couleur thème si non
                          color: isFavorite
                              ? Colors.red
                              : Theme.of(
                                  context,
                                ).colorScheme.onSurface.withOpacity(0.5),
                          size: 20,
                        ),
                        onPressed: () {
                          // Appelle la méthode pour basculer l'état
                          provider.toggleFavorite(country.name);
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
