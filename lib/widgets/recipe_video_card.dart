import 'package:flutter/material.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

class RecipeVideoCard extends StatefulWidget {
  const RecipeVideoCard({
    super.key,
    required this.videoId,
    required this.recipeTitle,
  });

  final String videoId;
  final String recipeTitle;

  @override
  State<RecipeVideoCard> createState() => _RecipeVideoCardState();
}

class _RecipeVideoCardState extends State<RecipeVideoCard> {
  YoutubePlayerController? _controller;

  @override
  void initState() {
    super.initState();
    _createController();
  }

  @override
  void didUpdateWidget(covariant RecipeVideoCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.videoId != widget.videoId) {
      _controller?.close();
      _createController();
    }
  }

  void _createController() {
    if (widget.videoId.isEmpty) {
      _controller = null;
      return;
    }

    _controller = YoutubePlayerController.fromVideoId(
      videoId: widget.videoId,
      autoPlay: false,
      params: const YoutubePlayerParams(
        showFullscreenButton: true,
        strictRelatedVideos: true,
      ),
    );
  }

  @override
  void dispose() {
    _controller?.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_controller == null) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: const Color(0xFFF0E5E8)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.ondemand_video_rounded, color: Color(0xFFDC5B6B)),
                SizedBox(width: 8),
                Text(
                  'Бейне кейін қосылады',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF221A21),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              '"${widget.recipeTitle}" рецепті үшін YouTube видеосы әлі енгізілген жоқ.',
              style: const TextStyle(
                fontSize: 14,
                height: 1.5,
                color: Color(0xFF6D616C),
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFF0E5E8)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: YoutubePlayer(controller: _controller!, aspectRatio: 16 / 9),
      ),
    );
  }
}
