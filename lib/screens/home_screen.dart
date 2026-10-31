import 'package:flutter/material.dart';
import 'package:veda_verse/widgets/jadi_buti_widget.dart';
import 'package:veda_verse/widgets/yoga_poses_widget.dart';
import '../theme/app_theme.dart';
import '../widgets/streak_bar.dart';
import '../widgets/todays_poses.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🌼 Animated Welcome Section
              FadeTransition(
                opacity: _fadeAnimation,
                child: SlideTransition(
                  position: _slideAnimation,
                  child: _welcomeBanner(context),
                ),
              ),

              const SizedBox(height: 22),

              // 🔥 Streak Bar
              const StreakBar(streakDays: 2, totalDays: 30),

              const SizedBox(height: 26),

              // 🧘‍♀️ Today's Poses
              FadeTransition(
                opacity: _fadeAnimation,
                child: const TodayPoses(),
              ),

              const SizedBox(height: 26),

              // 🌿 Jadi Buti Section
              FadeTransition(
                opacity: _fadeAnimation,
                child: const JadiButiWidget(),
              ),

              const SizedBox(height: 26),

              // 🎥 Yoga Pose Tutorials Section
              FadeTransition(
                opacity: _fadeAnimation,
                child: const YogaPosesWidget(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _welcomeBanner(BuildContext context) {
    return Container(
      width: double.infinity,
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          colors: [AppColors.primaryDark, AppColors.primary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryDark.withValues(alpha: 0.25),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Decorative leaves in the corners
          Positioned(
            right: -18,
            top: -18,
            child: Icon(Icons.spa,
                size: 120, color: Colors.white.withValues(alpha: 0.08)),
          ),
          Positioned(
            left: -10,
            bottom: -14,
            child: Icon(Icons.eco,
                size: 70, color: Colors.white.withValues(alpha: 0.06)),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "🙏  Namaste",
                  style: TextStyle(
                    color: AppColors.saffronLight,
                    fontSize: 14,
                    letterSpacing: 1.2,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Welcome to VedaVerse',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: Colors.white,
                        fontSize: 26,
                      ),
                ),
                const SizedBox(height: 10),
                Text(
                  '“Find your balance between mind, body & nature.”',
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.4,
                    color: Colors.white.withValues(alpha: 0.85),
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  width: 70,
                  height: 3,
                  decoration: BoxDecoration(
                    color: AppColors.saffron,
                    borderRadius: BorderRadius.circular(3),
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
