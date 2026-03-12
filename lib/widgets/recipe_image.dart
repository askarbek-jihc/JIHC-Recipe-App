import 'package:flutter/material.dart';

class RecipeImage extends StatelessWidget {
  const RecipeImage({
    super.key,
    required this.imageUrl,
    this.fit = BoxFit.cover,
  });

  final String imageUrl;
  final BoxFit fit;

  bool get _isAssetImage => imageUrl.startsWith('assets/');

  @override
  Widget build(BuildContext context) {
    if (_isAssetImage) {
      return Image.asset(
        imageUrl,
        fit: fit,
        errorBuilder: (context, error, stackTrace) {
          return const _RecipeImageFallback();
        },
      );
    }

    return Image.network(
      imageUrl,
      fit: fit,
      errorBuilder: (context, error, stackTrace) {
        return const _RecipeImageFallback();
      },
    );
  }
}

class _RecipeImageFallback extends StatelessWidget {
  const _RecipeImageFallback();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF7F0E9),
        border: Border.all(color: const Color(0xFFE4D7CD)),
      ),
      child: Center(
        child: Container(
          height: 86,
          width: 86,
          decoration: BoxDecoration(
            color: const Color(0xFFE7F2EF),
            borderRadius: BorderRadius.circular(26),
          ),
          child: const Icon(
            Icons.restaurant_menu_rounded,
            size: 42,
            color: Color(0xFF2E7C78),
          ),
        ),
      ),
    );
  }
}
