import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'ayur_ui.dart';

class StreakBar extends StatelessWidget {
  final int streakDays;
  final int totalDays;

  const StreakBar({
    super.key,
    required this.streakDays,
    this.totalDays = 7,
  });

  @override
  Widget build(BuildContext context) {
    return AyurCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Your Sadhana Streak',
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppColors.primaryDark,
                        fontSize: 18,
                      ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.saffronLight,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Streak: $streakDays days 🔥',
                  style: const TextStyle(
                    color: AppColors.terracotta,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              spacing: 10,
              children: List.generate(totalDays, (index) {
                bool isCompleted = index < streakDays;
                return Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: isCompleted
                        ? const LinearGradient(
                            colors: [AppColors.saffron, AppColors.terracotta],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          )
                        : null,
                    color: isCompleted ? null : AppColors.background,
                    border: Border.all(
                      color: isCompleted ? Colors.transparent : AppColors.sand,
                    ),
                  ),
                  child: Center(
                    child: isCompleted
                        ? const Icon(Icons.local_fire_department,
                            color: Colors.white, size: 18)
                        : Text(
                            '${index + 1}',
                            style: const TextStyle(
                              color: AppColors.textMuted,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                  ),
                );
              }),
            ),
          ),
        ],
      ),
    );
  }
}
