import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import '../theme/app_theme.dart';
import '../widgets/ayur_ui.dart';

class YogaPoseDetailScreen extends StatefulWidget {
  final String name;
  final String videoId;
  final String description;

  const YogaPoseDetailScreen({
    super.key,
    required this.name,
    required this.videoId,
    required this.description,
  });

  @override
  State<YogaPoseDetailScreen> createState() => _YogaPoseDetailScreenState();
}

class _YogaPoseDetailScreenState extends State<YogaPoseDetailScreen> {
  late YoutubePlayerController _controller;
  bool _isPlayerReady = false;

  @override
  void initState() {
    super.initState();
    _controller = YoutubePlayerController(
      initialVideoId: widget.videoId,
      flags: const YoutubePlayerFlags(
        autoPlay: false,
        mute: false,
        loop: false,
        enableCaption: true,
      ),
    )..addListener(() {
        if (_controller.value.isReady && !_isPlayerReady) {
          setState(() => _isPlayerReady = true);
        }
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.name),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// --- YouTube Player ---
              Container(
                clipBehavior: Clip.hardEdge,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.sand, width: 2),
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    YoutubePlayer(
                      controller: _controller,
                      showVideoProgressIndicator: true,
                      progressIndicatorColor: AppColors.saffron,
                      progressColors: const ProgressBarColors(
                        playedColor: AppColors.saffron,
                        handleColor: AppColors.terracotta,
                      ),
                    ),
                    if (!_isPlayerReady)
                      const CircularProgressIndicator(
                        color: AppColors.saffron,
                      ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              /// --- Pose Name ---
              Text(
                widget.name,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: AppColors.primaryDark,
                    ),
              ),
              const SizedBox(height: 8),
              const OrnamentDivider(),

              const SizedBox(height: 14),

              /// --- Description ---
              AyurCard(
                child: Text(
                  widget.description,
                  style: const TextStyle(fontSize: 16, height: 1.6),
                ),
              ),

              const SizedBox(height: 24),

              /// --- Benefits ---
              const SectionHeader(title: "Benefits", icon: Icons.spa),
              _buildBulletPoints([
                "Improves flexibility and strengthens muscles.",
                "Enhances posture, balance, and focus.",
                "Relieves stress and promotes relaxation.",
                "Increases blood flow and lung capacity."
              ], Icons.eco, AppColors.kapha),

              const SizedBox(height: 24),

              /// --- Precautions ---
              const SectionHeader(
                  title: "Precautions", icon: Icons.warning_amber_rounded),
              _buildBulletPoints([
                "Avoid if you have recent injuries or back pain.",
                "Do not overstretch — maintain comfort level.",
                "Consult a doctor before practicing during pregnancy.",
              ], Icons.error_outline, AppColors.terracotta),

              const SizedBox(height: 30),

              /// --- Closing message ---
              Center(
                child: Column(
                  children: [
                    const Icon(Icons.self_improvement,
                        size: 40, color: AppColors.saffron),
                    const SizedBox(height: 8),
                    Text(
                      "Practice mindfully 🌿",
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: AppColors.primary,
                            fontSize: 18,
                          ),
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Helper for bullet-point text
  Widget _buildBulletPoints(List<String> points, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, top: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: points.map((p) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(icon, size: 18, color: color),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    p,
                    style: const TextStyle(fontSize: 15, height: 1.4),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
