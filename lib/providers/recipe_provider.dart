import 'package:flutter/foundation.dart';

import '../models/recipe.dart';
import '../services/local_storage_service.dart';

enum RecipeFilter { all, official, community }

extension RecipeFilterX on RecipeFilter {
  String get label {
    switch (this) {
      case RecipeFilter.all:
        return 'Барлығы';
      case RecipeFilter.official:
        return 'Кантин';
      case RecipeFilter.community:
        return 'Стамбул';
    }
  }
}

class RecipeProvider extends ChangeNotifier {
  RecipeProvider({required this.localStorageService});

  final LocalStorageService localStorageService;

  final List<Recipe> _recipes = [];
  bool _isLoading = true;
  String _searchQuery = '';
  RecipeFilter _selectedFilter = RecipeFilter.all;

  bool get isLoading => _isLoading;
  String get searchQuery => _searchQuery;
  RecipeFilter get selectedFilter => _selectedFilter;
  List<Recipe> get recipes => List.unmodifiable(_recipes);

  List<Recipe> get filteredRecipes {
    final query = _searchQuery.trim().toLowerCase();

    return _recipes.where((recipe) {
      final matchesFilter = switch (_selectedFilter) {
        RecipeFilter.all => true,
        RecipeFilter.official => recipe.venue == RecipeVenue.kantin,
        RecipeFilter.community => recipe.venue == RecipeVenue.istanbulCafe,
      };

      if (!matchesFilter) {
        return false;
      }

      if (query.isEmpty) {
        return true;
      }

      final searchableValues = [
        recipe.title,
        recipe.description,
        recipe.author,
        recipe.category.label,
        recipe.venue.label,
        ...recipe.ingredients.map((ingredient) => ingredient.name),
      ].join(' ').toLowerCase();

      return searchableValues.contains(query);
    }).toList();
  }

  List<Recipe> get favoriteRecipes =>
      _recipes.where((recipe) => recipe.isFavorite).toList();

  Recipe? getRecipeById(String id) {
    for (final recipe in _recipes) {
      if (recipe.id == id) {
        return recipe;
      }
    }

    return null;
  }

  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();

    final storedRecipes = await localStorageService.loadRecipes();
    _recipes
      ..clear()
      ..addAll(storedRecipes);

    _isLoading = false;
    notifyListeners();
  }

  void setSearchQuery(String value) {
    if (_searchQuery == value) {
      return;
    }

    _searchQuery = value;
    notifyListeners();
  }

  void setSelectedFilter(RecipeFilter filter) {
    if (_selectedFilter == filter) {
      return;
    }

    _selectedFilter = filter;
    notifyListeners();
  }

  Future<void> toggleFavorite(String recipeId) async {
    final index = _recipes.indexWhere((recipe) => recipe.id == recipeId);
    if (index == -1) {
      return;
    }

    final recipe = _recipes[index];
    _recipes[index] = recipe.copyWith(isFavorite: !recipe.isFavorite);
    await _persist();
  }

  Future<void> addRecipe(Recipe recipe) async {
    _recipes.insert(0, recipe);
    await _persist();
  }

  Future<void> updateRecipe(Recipe updatedRecipe) async {
    final index = _recipes.indexWhere(
      (recipe) => recipe.id == updatedRecipe.id,
    );
    if (index == -1) {
      return;
    }

    _recipes[index] = updatedRecipe;
    await _persist();
  }

  Future<void> deleteRecipe(String recipeId) async {
    _recipes.removeWhere((recipe) => recipe.id == recipeId);
    await _persist();
  }

  Future<void> _persist() async {
    await localStorageService.saveRecipes(_recipes);
    notifyListeners();
  }
}
