import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/recipe.dart';
import '../providers/recipe_provider.dart';
import '../widgets/ingredient_list.dart';
import '../widgets/recipe_image.dart';
import '../widgets/recipe_video_card.dart';

class RecipeDetailsScreen extends StatefulWidget {
  const RecipeDetailsScreen({super.key, required this.recipeId});

  final String recipeId;

  @override
  State<RecipeDetailsScreen> createState() => _RecipeDetailsScreenState();
}

class _RecipeDetailsScreenState extends State<RecipeDetailsScreen> {
  int _selectedServings = 0;
  bool _showNutritionTotal = true;

  @override
  Widget build(BuildContext context) {
    return Consumer<RecipeProvider>(
      builder: (context, provider, _) {
        final recipe = provider.getRecipeById(widget.recipeId);

        if (recipe == null) {
          return Scaffold(
            appBar: AppBar(),
            body: const Center(
              child: Text(
                'Рецепт табылмады',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
              ),
            ),
          );
        }

        final selectedServings = _selectedServings == 0
            ? recipe.baseServings
            : _selectedServings;
        final scaleFactor = selectedServings / recipe.baseServings;
        final scaledNutrition = recipe.nutrition.scale(scaleFactor);
        final nutritionPerServing = scaledNutrition.perServing(
          selectedServings,
        );

        return Scaffold(
          body: ListView(
            padding: EdgeInsets.zero,
            children: [
              Stack(
                children: [
                  SizedBox(
                    height: 320,
                    width: double.infinity,
                    child: Hero(
                      tag: 'recipe-image-${recipe.id}',
                      child: RecipeImage(imageUrl: recipe.imageUrl),
                    ),
                  ),
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: const Color(0xFF211915).withValues(alpha: 0.18),
                      ),
                    ),
                  ),
                  SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                      child: Row(
                        children: [
                          _CircleActionButton(
                            icon: Icons.arrow_back_rounded,
                            onPressed: () => Navigator.of(context).pop(),
                          ),
                          const Spacer(),
                          _CircleActionButton(
                            icon: recipe.isFavorite
                                ? Icons.favorite_rounded
                                : Icons.favorite_border_rounded,
                            iconColor: const Color(0xFFB85C38),
                            onPressed: () => provider.toggleFavorite(recipe.id),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Transform.translate(
                offset: const Offset(0, -34),
                child: Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      padding: const EdgeInsets.fromLTRB(20, 20, 20, 22),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFFCF8),
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: const Color(0xFFE4D7CD)),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(
                              0xFF2A222C,
                            ).withValues(alpha: 0.06),
                            blurRadius: 24,
                            offset: const Offset(0, 16),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 7,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF5E6DC),
                              border: Border.all(
                                color: const Color(0xFFE2C8BB),
                              ),
                              borderRadius: BorderRadius.circular(999),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.03),
                                  blurRadius: 8,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Text(
                              recipe.venue.label,
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF8D4C35),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            recipe.title,
                            style: const TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.w900,
                              color: Color(0xFF241B17),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            recipe.description,
                            style: const TextStyle(
                              fontSize: 15,
                              height: 1.65,
                              color: Color(0xFF655954),
                            ),
                          ),
                          const SizedBox(height: 18),
                          Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: [
                              _DetailChip(
                                icon: Icons.schedule_rounded,
                                text: recipe.cookTime,
                              ),
                              _DetailChip(
                                icon: Icons.people_alt_rounded,
                                text: '${recipe.baseServings} адам',
                              ),
                              _DetailChip(
                                icon: Icons.local_fire_department_rounded,
                                text: recipe.difficulty,
                              ),
                            ],
                          ),
                          const SizedBox(height: 18),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF7F0E9),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: const Color(0xFFE7DBD1),
                              ),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  height: 46,
                                  width: 46,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFE7F2EF),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: const Icon(
                                    Icons.restaurant_rounded,
                                    color: Color(0xFF2E7C78),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'Тағам түрі',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                          color: Color(0xFF7E716A),
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        recipe.author,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w800,
                                          color: Color(0xFF2D2420),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 6),
                          const _SectionTitle(
                            title: 'Персон саны',
                            subtitle:
                                'Ингредиент көлемі автоматты түрде осы санға сай өзгереді.',
                          ),
                          const SizedBox(height: 14),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 18,
                              vertical: 18,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFFCF8),
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(
                                color: const Color(0xFFE9DDD4),
                              ),
                            ),
                            child: Row(
                              children: [
                                _ServingsButton(
                                  icon: Icons.remove_rounded,
                                  onPressed: selectedServings > 1
                                      ? () => setState(
                                          () => _selectedServings =
                                              selectedServings - 1,
                                        )
                                      : null,
                                ),
                                Expanded(
                                  child: Column(
                                    children: [
                                      Text(
                                        '$selectedServings',
                                        style: const TextStyle(
                                          fontSize: 28,
                                          fontWeight: FontWeight.w900,
                                          color: Color(0xFF241B17),
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      const Text(
                                        'адамға арналған нұсқа',
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: Color(0xFF7B6E67),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                _ServingsButton(
                                  icon: Icons.add_rounded,
                                  onPressed: selectedServings < 20
                                      ? () => setState(
                                          () => _selectedServings =
                                              selectedServings + 1,
                                        )
                                      : null,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 28),
                          const _SectionTitle(
                            title: 'Қоректік құндылық',
                            subtitle:
                                'Төмендегі КБЖУ көрсеткіштері таңдалған адам санына сай қайта есептеледі.',
                          ),
                          const SizedBox(height: 14),
                          Row(
                            children: [
                              Expanded(
                                child: _NutritionModeChip(
                                  label: 'Жалпы',
                                  isSelected: _showNutritionTotal,
                                  onTap: () => setState(
                                    () => _showNutritionTotal = true,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: _NutritionModeChip(
                                  label: '1 адамға',
                                  isSelected: !_showNutritionTotal,
                                  onTap: () => setState(
                                    () => _showNutritionTotal = false,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: [
                              _NutritionTile(
                                title: 'Калория',
                                value: _showNutritionTotal
                                    ? '${scaledNutrition.calories.round()} ккал'
                                    : '${nutritionPerServing.calories.round()} ккал',
                                subtitle: _showNutritionTotal
                                    ? '1 адамға ${nutritionPerServing.calories.round()} ккал'
                                    : 'Жалпы ${scaledNutrition.calories.round()} ккал',
                                accent: const Color(0xFFE77B47),
                              ),
                              _NutritionTile(
                                title: 'Ақуыз',
                                value: _showNutritionTotal
                                    ? '${scaledNutrition.protein.round()} г'
                                    : '${nutritionPerServing.protein.round()} г',
                                subtitle: _showNutritionTotal
                                    ? '1 адамға ${nutritionPerServing.protein.round()} г'
                                    : 'Жалпы ${scaledNutrition.protein.round()} г',
                                accent: const Color(0xFFDC5B6B),
                              ),
                              _NutritionTile(
                                title: 'Май',
                                value: _showNutritionTotal
                                    ? '${scaledNutrition.fat.round()} г'
                                    : '${nutritionPerServing.fat.round()} г',
                                subtitle: _showNutritionTotal
                                    ? '1 адамға ${nutritionPerServing.fat.round()} г'
                                    : 'Жалпы ${scaledNutrition.fat.round()} г',
                                accent: const Color(0xFF6C4A8B),
                              ),
                              _NutritionTile(
                                title: 'Көмірсу',
                                value: _showNutritionTotal
                                    ? '${scaledNutrition.carbs.round()} г'
                                    : '${nutritionPerServing.carbs.round()} г',
                                subtitle: _showNutritionTotal
                                    ? '1 адамға ${nutritionPerServing.carbs.round()} г'
                                    : 'Жалпы ${scaledNutrition.carbs.round()} г',
                                accent: const Color(0xFF3F9B8C),
                              ),
                            ],
                          ),
                          const SizedBox(height: 28),
                          const _SectionTitle(
                            title: 'Құрамы',
                            subtitle:
                                'Өлшемдер таңдалған адам санына сай берілді.',
                          ),
                          const SizedBox(height: 14),
                          IngredientList(
                            items: recipe.ingredients,
                            scaleFactor: scaleFactor,
                          ),
                          const SizedBox(height: 28),
                          const _SectionTitle(
                            title: 'Дайындау қадамдары',
                            subtitle:
                                'Реттілікпен орындасаңыз, нәтиже әлдеқайда жақсы болады.',
                          ),
                          const SizedBox(height: 14),
                          ...recipe.instructions.asMap().entries.map(
                            (entry) => Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: Container(
                                padding: const EdgeInsets.all(18),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFFCF8),
                                  borderRadius: BorderRadius.circular(24),
                                  border: Border.all(
                                    color: const Color(0xFFE9DDD4),
                                  ),
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      height: 38,
                                      width: 38,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFF5E6DC),
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                      child: Text(
                                        '${entry.key + 1}',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w900,
                                          color: Color(0xFFB85C38),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 14),
                                    Expanded(
                                      child: Text(
                                        entry.value,
                                        style: const TextStyle(
                                          fontSize: 15,
                                          height: 1.65,
                                          color: Color(0xFF4A3D36),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 28),
                          const _SectionTitle(
                            title: 'Дайындау видеосы',
                            subtitle:
                                'Рецептті видео арқылы бірге қарап шығуға болады.',
                          ),
                          const SizedBox(height: 14),
                          RecipeVideoCard(
                            videoId: recipe.youtubeVideoId,
                            recipeTitle: recipe.title,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _CircleActionButton extends StatelessWidget {
  const _CircleActionButton({
    required this.icon,
    required this.onPressed,
    this.iconColor = const Color(0xFF241B17),
  });

  final IconData icon;
  final VoidCallback onPressed;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white.withValues(alpha: 0.94),
      shape: const CircleBorder(),
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: const Color(0xFFE6D9D0)),
        ),
        child: IconButton(
          onPressed: onPressed,
          icon: Icon(icon, color: iconColor),
        ),
      ),
    );
  }
}

class _DetailChip extends StatelessWidget {
  const _DetailChip({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFF6EFE8),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFEBDED4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: const Color(0xFFB85C38)),
          const SizedBox(width: 7),
          Text(
            text,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              color: Color(0xFF4A3D36),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w900,
            color: Color(0xFF241B17),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          subtitle,
          style: const TextStyle(
            fontSize: 14,
            height: 1.55,
            color: Color(0xFF655954),
          ),
        ),
      ],
    );
  }
}

class _ServingsButton extends StatelessWidget {
  const _ServingsButton({required this.icon, required this.onPressed});

  final IconData icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final isEnabled = onPressed != null;
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        height: 52,
        width: 52,
        decoration: BoxDecoration(
          color: isEnabled ? const Color(0xFFF5E6DC) : const Color(0xFFF2EBE5),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isEnabled
                ? const Color(0xFFE5CFC3)
                : const Color(0xFFE6DDD7),
          ),
        ),
        child: Icon(
          icon,
          color: isEnabled ? const Color(0xFFB85C38) : const Color(0xFFB4A8A1),
        ),
      ),
    );
  }
}

class _NutritionTile extends StatelessWidget {
  const _NutritionTile({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.accent,
  });

  final String title;
  final String value;
  final String subtitle;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: (MediaQuery.of(context).size.width - 52) / 2,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFFFFFCF8),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: const Color(0xFFE9DDD4)),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF2A222C).withValues(alpha: 0.03),
              blurRadius: 10,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 10,
              width: 38,
              decoration: BoxDecoration(
                color: accent,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              title,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: Color(0xFF7B6E67),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: Color(0xFF241B17),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 12,
                height: 1.45,
                color: Color(0xFF7B6E67),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NutritionModeChip extends StatelessWidget {
  const _NutritionModeChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFB85C38) : const Color(0xFFFFFCF8),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? const Color(0xFFB85C38)
                : const Color(0xFFE9DDD4),
          ),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontWeight: FontWeight.w800,
            color: isSelected ? Colors.white : const Color(0xFF655954),
          ),
        ),
      ),
    );
  }
}
