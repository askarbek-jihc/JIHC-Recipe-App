enum RecipeCategory { official, community }

enum RecipeVenue { special, kantin, istanbulCafe }

extension RecipeCategoryX on RecipeCategory {
  String get label {
    switch (this) {
      case RecipeCategory.official:
        return 'Ресми';
      case RecipeCategory.community:
        return 'Студенттік';
    }
  }

  static RecipeCategory fromString(String value) {
    return RecipeCategory.values.firstWhere(
      (category) => category.name == value,
      orElse: () => RecipeCategory.community,
    );
  }
}

extension RecipeVenueX on RecipeVenue {
  String get label {
    switch (this) {
      case RecipeVenue.special:
        return 'Арнайы';
      case RecipeVenue.kantin:
        return 'Кантин';
      case RecipeVenue.istanbulCafe:
        return 'Стамбул';
    }
  }

  static RecipeVenue fromString(String value) {
    return RecipeVenue.values.firstWhere(
      (venue) => venue.name == value,
      orElse: () => RecipeVenue.special,
    );
  }
}

class NutritionInfo {
  const NutritionInfo({
    required this.calories,
    required this.protein,
    required this.fat,
    required this.carbs,
  });

  final double calories;
  final double protein;
  final double fat;
  final double carbs;

  NutritionInfo scale(double factor) {
    return NutritionInfo(
      calories: calories * factor,
      protein: protein * factor,
      fat: fat * factor,
      carbs: carbs * factor,
    );
  }

  NutritionInfo perServing(int servings) {
    if (servings <= 0) {
      return this;
    }

    return NutritionInfo(
      calories: calories / servings,
      protein: protein / servings,
      fat: fat / servings,
      carbs: carbs / servings,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'calories': calories,
      'protein': protein,
      'fat': fat,
      'carbs': carbs,
    };
  }

  factory NutritionInfo.fromMap(Map<String, dynamic> map) {
    double parse(String key) => (map[key] as num?)?.toDouble() ?? 0;

    return NutritionInfo(
      calories: parse('calories'),
      protein: parse('protein'),
      fat: parse('fat'),
      carbs: parse('carbs'),
    );
  }
}

class RecipeIngredient {
  const RecipeIngredient({
    required this.name,
    this.quantity,
    this.unit = '',
    this.note = '',
    this.scalable = true,
  });

  final String name;
  final double? quantity;
  final String unit;
  final String note;
  final bool scalable;

  double? scaledQuantity(double factor) {
    if (quantity == null) {
      return null;
    }

    if (!scalable) {
      return quantity;
    }

    return quantity! * factor;
  }

  String amountLabel(double factor) {
    final scaled = scaledQuantity(factor);
    if (scaled == null) {
      return note.isEmpty ? 'Қалауыңызша' : note;
    }

    final value = _formatNumber(scaled);
    return unit.isEmpty ? value : '$value $unit';
  }

  String titleLabel() {
    return name;
  }

  String subtitleLabel() {
    if (quantity == null) {
      return '';
    }

    return note;
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'quantity': quantity,
      'unit': unit,
      'note': note,
      'scalable': scalable,
    };
  }

  factory RecipeIngredient.fromMap(Map<String, dynamic> map) {
    final rawQuantity = map['quantity'];
    return RecipeIngredient(
      name: map['name'] as String? ?? '',
      quantity: rawQuantity is num ? rawQuantity.toDouble() : null,
      unit: map['unit'] as String? ?? '',
      note: map['note'] as String? ?? '',
      scalable: map['scalable'] as bool? ?? true,
    );
  }

  static String _formatNumber(double value) {
    if (value == value.roundToDouble()) {
      return value.toInt().toString();
    }

    return value
        .toStringAsFixed(value < 10 ? 1 : 2)
        .replaceFirst(RegExp(r'0+$'), '')
        .replaceFirst(RegExp(r'\.$'), '');
  }
}

class Recipe {
  const Recipe({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.ingredients,
    required this.instructions,
    required this.cookTime,
    required this.baseServings,
    required this.difficulty,
    required this.category,
    required this.venue,
    required this.author,
    required this.nutrition,
    this.youtubeVideoId = '',
    this.isFavorite = false,
    this.isUserCreated = false,
  });

  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final List<RecipeIngredient> ingredients;
  final List<String> instructions;
  final String cookTime;
  final int baseServings;
  final String difficulty;
  final RecipeCategory category;
  final RecipeVenue venue;
  final String author;
  final NutritionInfo nutrition;
  final String youtubeVideoId;
  final bool isFavorite;
  final bool isUserCreated;

  Recipe copyWith({
    String? id,
    String? title,
    String? description,
    String? imageUrl,
    List<RecipeIngredient>? ingredients,
    List<String>? instructions,
    String? cookTime,
    int? baseServings,
    String? difficulty,
    RecipeCategory? category,
    RecipeVenue? venue,
    String? author,
    NutritionInfo? nutrition,
    String? youtubeVideoId,
    bool? isFavorite,
    bool? isUserCreated,
  }) {
    return Recipe(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      ingredients: ingredients ?? this.ingredients,
      instructions: instructions ?? this.instructions,
      cookTime: cookTime ?? this.cookTime,
      baseServings: baseServings ?? this.baseServings,
      difficulty: difficulty ?? this.difficulty,
      category: category ?? this.category,
      venue: venue ?? this.venue,
      author: author ?? this.author,
      nutrition: nutrition ?? this.nutrition,
      youtubeVideoId: youtubeVideoId ?? this.youtubeVideoId,
      isFavorite: isFavorite ?? this.isFavorite,
      isUserCreated: isUserCreated ?? this.isUserCreated,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'imageUrl': imageUrl,
      'ingredients': ingredients
          .map((ingredient) => ingredient.toMap())
          .toList(),
      'instructions': instructions,
      'cookTime': cookTime,
      'baseServings': baseServings,
      'difficulty': difficulty,
      'category': category.name,
      'venue': venue.name,
      'author': author,
      'nutrition': nutrition.toMap(),
      'youtubeVideoId': youtubeVideoId,
      'isFavorite': isFavorite,
      'isUserCreated': isUserCreated,
    };
  }

  factory Recipe.fromMap(Map<String, dynamic> map) {
    return Recipe(
      id: map['id'] as String? ?? '',
      title: map['title'] as String? ?? '',
      description: map['description'] as String? ?? '',
      imageUrl: map['imageUrl'] as String? ?? '',
      ingredients: _toIngredientList(map['ingredients']),
      instructions: _toStringList(map['instructions']),
      cookTime: map['cookTime'] as String? ?? '',
      baseServings: (map['baseServings'] as num?)?.toInt() ?? 1,
      difficulty: map['difficulty'] as String? ?? '',
      category: RecipeCategoryX.fromString(
        map['category'] as String? ?? RecipeCategory.community.name,
      ),
      venue: RecipeVenueX.fromString(
        map['venue'] as String? ?? RecipeVenue.special.name,
      ),
      author: map['author'] as String? ?? '',
      nutrition: map['nutrition'] is Map
          ? NutritionInfo.fromMap(Map<String, dynamic>.from(map['nutrition']))
          : const NutritionInfo(calories: 0, protein: 0, fat: 0, carbs: 0),
      youtubeVideoId: map['youtubeVideoId'] as String? ?? '',
      isFavorite: map['isFavorite'] as bool? ?? false,
      isUserCreated: map['isUserCreated'] as bool? ?? false,
    );
  }

  static List<String> _toStringList(dynamic value) {
    if (value is List) {
      return value
          .whereType<Object>()
          .map((item) => item.toString())
          .where((item) => item.trim().isNotEmpty)
          .toList();
    }

    return const [];
  }

  static List<RecipeIngredient> _toIngredientList(dynamic value) {
    if (value is List) {
      return value
          .whereType<Map>()
          .map(
            (item) => RecipeIngredient.fromMap(Map<String, dynamic>.from(item)),
          )
          .toList();
    }

    return const [];
  }
}
