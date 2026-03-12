import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:jihc_recipes/models/recipe.dart';
import 'package:jihc_recipes/providers/recipe_provider.dart';
import 'package:jihc_recipes/services/local_storage_service.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('provider loads sample recipes and persists favorites', () async {
    final provider = RecipeProvider(localStorageService: LocalStorageService());

    await provider.initialize();

    expect(provider.recipes, isNotEmpty);
    expect(
      provider.recipes.any(
        (recipe) => recipe.category == RecipeCategory.official,
      ),
      isTrue,
    );

    final firstRecipeId = provider.recipes.first.id;
    await provider.toggleFavorite(firstRecipeId);

    expect(provider.getRecipeById(firstRecipeId)?.isFavorite, isTrue);

    final reloadedProvider = RecipeProvider(
      localStorageService: LocalStorageService(),
    );

    await reloadedProvider.initialize();

    expect(reloadedProvider.getRecipeById(firstRecipeId)?.isFavorite, isTrue);
  });
}
