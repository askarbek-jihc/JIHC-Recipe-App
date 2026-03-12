import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/recipe_provider.dart';
import '../widgets/recipe_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key, required this.onRecipeTap});

  final ValueChanged<String> onRecipeTap;

  @override
  Widget build(BuildContext context) {
    return Consumer<RecipeProvider>(
      builder: (context, provider, _) {
        if (provider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        final favorites = provider.favoriteRecipes;

        return SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 32),
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFCF8),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: const Color(0xFFE4D7CD)),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF1E1A1D).withValues(alpha: 0.045),
                      blurRadius: 22,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text(
                                'Таңдаулы тағамдар',
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w900,
                                  color: Color(0xFF241B17),
                                ),
                              ),
                              SizedBox(height: 8),
                              Text(
                                'Ұнаған рецепттеріңізді бір жерден ашып, кейін тез қайта таба аласыз.',
                                style: TextStyle(
                                  fontSize: 15,
                                  height: 1.55,
                                  color: Color(0xFF655954),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          height: 52,
                          width: 52,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF5E7DE),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: const Icon(
                            Icons.favorite_rounded,
                            color: Color(0xFFB85C38),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE7F2EF),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: const Color(0xFFD4E6E1)),
                      ),
                      child: Row(
                        children: [
                          Container(
                            height: 38,
                            width: 38,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Icon(
                              Icons.bookmark_added_rounded,
                              color: Color(0xFF2E7C78),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            '${favorites.length} рецепт сақталған',
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF244B49),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              if (favorites.isEmpty)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 36,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFFCF8),
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(color: const Color(0xFFE4D7CD)),
                  ),
                  child: const Column(
                    children: [
                      Icon(
                        Icons.favorite_border_rounded,
                        size: 46,
                        color: Color(0xFFB85C38),
                      ),
                      SizedBox(height: 16),
                      Text(
                        'Таңдаулы рецепттер жоқ',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF241B17),
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Ұнаған тағамды жүрек белгісі арқылы сақтап қойыңыз.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          height: 1.5,
                          color: Color(0xFF655954),
                        ),
                      ),
                    ],
                  ),
                )
              else ...[
                const Padding(
                  padding: EdgeInsets.only(bottom: 14),
                  child: Text(
                    'Сақталған рецепттер',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF241B17),
                    ),
                  ),
                ),
                ...favorites.map(
                  (recipe) => Padding(
                    padding: const EdgeInsets.only(bottom: 18),
                    child: RecipeCard(
                      recipe: recipe,
                      onTap: () => onRecipeTap(recipe.id),
                      onFavoriteToggle: () =>
                          provider.toggleFavorite(recipe.id),
                    ),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
