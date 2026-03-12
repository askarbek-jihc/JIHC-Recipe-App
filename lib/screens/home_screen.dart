import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/recipe_provider.dart';
import '../widgets/recipe_card.dart';
import '../widgets/search_bar.dart';
import 'favorites_screen.dart';
import 'recipe_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  void _openRecipeDetails(String recipeId) {
    Navigator.of(context).push(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 360),
        reverseTransitionDuration: const Duration(milliseconds: 260),
        pageBuilder: (_, animation, secondaryAnimation) =>
            RecipeDetailsScreen(recipeId: recipeId),
        transitionsBuilder: (_, animation, secondaryAnimation, child) {
          final curved = CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
          );

          return FadeTransition(
            opacity: Tween<double>(begin: 0.2, end: 1).animate(curved),
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0.08, 0),
                end: Offset.zero,
              ).animate(curved),
              child: child,
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: 'Басты бет',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_rounded),
            label: 'Таңдаулылар',
          ),
        ],
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          _HomeFeed(onRecipeTap: _openRecipeDetails),
          FavoritesScreen(onRecipeTap: _openRecipeDetails),
        ],
      ),
    );
  }
}

class _HomeFeed extends StatelessWidget {
  const _HomeFeed({required this.onRecipeTap});

  final ValueChanged<String> onRecipeTap;

  @override
  Widget build(BuildContext context) {
    return Consumer<RecipeProvider>(
      builder: (context, provider, _) {
        if (provider.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        final recipes = provider.filteredRecipes;
        final favoriteCount = provider.favoriteRecipes.length;

        return SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 32),
            children: [
              Container(
                padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFCF8),
                  borderRadius: BorderRadius.circular(32),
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
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF4E6DC),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: const Text(
                            'JIHC таңдауы',
                            style: TextStyle(
                              color: Color(0xFF98553B),
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const Spacer(),
                        Container(
                          height: 40,
                          width: 40,
                          decoration: BoxDecoration(
                            color: const Color(0xFFE7F1EF),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Icon(
                            Icons.auto_awesome_rounded,
                            size: 20,
                            color: Color(0xFF2E7C78),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'JIHC Рецепттері',
                      style: TextStyle(
                        color: Color(0xFF7A6D66),
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Бүгін не жейсіз?',
                      style: TextStyle(
                        color: Color(0xFF241B17),
                        fontSize: 26,
                        fontWeight: FontWeight.w900,
                        height: 1.1,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Кантин мен Стамбул кафесіндегі танымал тағамдарды бір жерден қарап шығыңыз.',
                      style: TextStyle(
                        color: Color(0xFF655954),
                        fontSize: 13,
                        height: 1.45,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: _HeaderMetric(
                            icon: Icons.menu_book_rounded,
                            title: '${provider.recipes.length}',
                            subtitle: 'Рецепт',
                            backgroundColor: const Color(0xFFF6E8E1),
                            iconBackgroundColor: const Color(0xFFFFF7F3),
                            iconColor: const Color(0xFF9C563C),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _HeaderMetric(
                            icon: Icons.favorite_rounded,
                            title: '$favoriteCount',
                            subtitle: 'Таңдаулы',
                            backgroundColor: const Color(0xFFE7F2EF),
                            iconBackgroundColor: const Color(0xFFF8FCFB),
                            iconColor: const Color(0xFF2E7C78),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
              RecipeSearchBar(
                value: provider.searchQuery,
                onChanged: provider.setSearchQuery,
              ),
              const SizedBox(height: 18),
              SizedBox(
                height: 42,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: RecipeFilter.values.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    final filter = RecipeFilter.values[index];
                    final isSelected = provider.selectedFilter == filter;

                    return ChoiceChip(
                      label: Text(filter.label),
                      selected: isSelected,
                      onSelected: (_) => provider.setSelectedFilter(filter),
                      showCheckmark: false,
                      selectedColor: const Color(0xFFB85C38),
                      backgroundColor: const Color(0xFFFFFCF8),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      labelStyle: TextStyle(
                        color: isSelected
                            ? Colors.white
                            : const Color(0xFF655954),
                        fontWeight: FontWeight.w700,
                      ),
                      side: BorderSide(
                        color: isSelected
                            ? const Color(0xFFB85C38)
                            : const Color(0xFFE4D7CD),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: const [
                  Text(
                    'Бүгінгі тағамдар',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF241B17),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              if (recipes.isEmpty)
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
                        Icons.search_off_rounded,
                        size: 46,
                        color: Color(0xFFB85C38),
                      ),
                      SizedBox(height: 16),
                      Text(
                        'Рецепт табылмады',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF241B17),
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Іздеу сөзін немесе сүзгіні өзгертіп көріңіз.',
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
              else
                ...recipes.map(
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
          ),
        );
      },
    );
  }
}

class _HeaderMetric extends StatelessWidget {
  const _HeaderMetric({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.backgroundColor,
    required this.iconBackgroundColor,
    required this.iconColor,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color backgroundColor;
  final Color iconBackgroundColor;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE8DCD3)),
      ),
      child: Row(
        children: [
          Container(
            height: 34,
            width: 34,
            decoration: BoxDecoration(
              color: iconBackgroundColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 17, color: iconColor),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF241B17),
                  ),
                ),
                const SizedBox(height: 1),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF7A6D66),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
