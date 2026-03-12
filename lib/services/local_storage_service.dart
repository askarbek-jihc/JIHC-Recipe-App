import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../data/sample_recipes.dart';
import '../models/recipe.dart';

class LocalStorageService {
  static const String _recipesKey = 'jihc_recipes_storage_v7';

  Future<List<Recipe>> loadRecipes() async {
    final prefs = await SharedPreferences.getInstance();
    final storedData = prefs.getString(_recipesKey);

    if (storedData == null || storedData.isEmpty) {
      return getSampleRecipes();
    }

    try {
      final decoded = jsonDecode(storedData) as List<dynamic>;
      final recipes = decoded
          .whereType<Map>()
          .map(
            (recipeMap) => Recipe.fromMap(Map<String, dynamic>.from(recipeMap)),
          )
          .toList();

      return recipes.isEmpty ? getSampleRecipes() : recipes;
    } catch (_) {
      return getSampleRecipes();
    }
  }

  Future<void> saveRecipes(List<Recipe> recipes) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(
      recipes.map((recipe) => recipe.toMap()).toList(),
    );
    await prefs.setString(_recipesKey, encoded);
  }
}
