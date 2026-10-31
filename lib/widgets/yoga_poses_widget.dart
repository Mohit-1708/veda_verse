import 'package:flutter/material.dart';
import '../screens/yoga_pose_detail_screen.dart';
import '../theme/app_theme.dart';
import 'ayur_ui.dart';

class YogaPosesWidget extends StatefulWidget {
  const YogaPosesWidget({super.key});

  @override
  State<YogaPosesWidget> createState() => _YogaPosesWidgetState();
}

class _YogaPosesWidgetState extends State<YogaPosesWidget> {
  final PageController _pageController = PageController(viewportFraction: 0.8);

  final List<Map<String, String>> yogaPoses = [
    {
      'name': 'Tadasana (Mountain Pose)',
      'videoId': 'TmnVRKygyk0',
      'description':
          'Tadasana improves posture, balance, and calm focus. It forms the base for all standing yoga poses.'
    },
    {
      'name': 'Vrikshasana (Tree Pose)',
      'videoId': 'A9OzH3kYvyU',
      'description':
          'Vrikshasana strengthens your legs and core while enhancing balance and concentration.'
    },
    {
      'name': 'Bhujangasana (Cobra Pose)',
      'videoId': 'WOmwRyHehAE',
      'description':
          'Bhujangasana increases spinal flexibility, strengthens the back, and opens the chest for better breathing.'
    },
    {
      'name': 'Adho Mukha Svanasana (Downward Dog)',
      'videoId': 'zK1cLctwBsk',
      'description':
          'Downward Dog stretches your entire body, relieves tension, and improves blood flow to the brain.'
    },
  ];

  String getYoutubeThumbnail(String videoId) {
    return 'https://img.youtube.com/vi/$videoId/hqdefault.jpg';
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(
          title: "Yoga Pose Tutorial",
          subtitle: "Learn each asana step by step",
          icon: Icons.play_circle_outline,
        ),
        const SizedBox(height: 8),

        SizedBox(
          height: 220,
          child: PageView.builder(
            controller: _pageController,
            itemCount: yogaPoses.length,
            itemBuilder: (context, index) {
              final pose = yogaPoses[index];

              return AnimatedBuilder(
                animation: _pageController,
                builder: (context, child) {
                  double value = 1.0;
                  if (_pageController.position.haveDimensions) {
                    value = (_pageController.page! - index);
                    value = (1 - (value.abs() * 0.3)).clamp(0.0, 1.0);
                  }
                  return Center(
                    child: SizedBox(
                      height: Curves.easeOut.transform(value) * 210,
                      width: Curves.easeOut.transform(value) * 320,
                      child: child,
                    ),
                  );
                },
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => YogaPoseDetailScreen(
                          name: pose['name']!,
                          videoId: pose['videoId']!,
                          description: pose['description']!,
                        ),
                      ),
                    );
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    clipBehavior: Clip.hardEdge,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: AppColors.sand, width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primaryDark.withValues(alpha: 0.15),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        // Load YouTube thumbnail dynamically
                        Image.network(
                          getYoutubeThumbnail(pose['videoId']!),
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Container(color: AppColors.primaryLight),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                AppColors.primaryDark.withValues(alpha: 0.85),
                                Colors.transparent
                              ],
                              begin: Alignment.bottomCenter,
                              end: Alignment.topCenter,
                            ),
                          ),
                        ),
                        Center(
                          child: Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: AppColors.saffron.withValues(alpha: 0.9),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.play_arrow,
                                size: 30, color: Colors.white),
                          ),
                        ),
                        Align(
                          alignment: Alignment.bottomLeft,
                          child: Padding(
                            padding: const EdgeInsets.all(14.0),
                            child: Text(
                              pose['name']!,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleLarge
                                  ?.copyWith(
                                    color: Colors.white,
                                    fontSize: 18,
                                  ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
