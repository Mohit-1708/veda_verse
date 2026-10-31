import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../services/dosha_predictor.dart';
import '../services/report_storage.dart';
import '../theme/app_theme.dart';
import '../widgets/ayur_ui.dart';

const Map<String, Color> doshaColors = {
  'Vata': AppColors.vata,
  'Pitta': AppColors.pitta,
  'Kapha': AppColors.kapha,
};

/// Vata / Pitta / Kapha percentage bars for a [DoshaResult].
class DoshaBars extends StatelessWidget {
  final DoshaResult result;

  const DoshaBars({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: result.shares.entries
          .map((e) => _doshaBar(e.key, e.value))
          .toList(),
    );
  }

  Widget _doshaBar(String name, double share) {
    final percent = (share * 100).round();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          SizedBox(
            width: 56,
            child: Text(
              name,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: share,
                minHeight: 12,
                backgroundColor: AppColors.background,
                color: doshaColors[name],
              ),
            ),
          ),
          SizedBox(
            width: 48,
            child: Text(
              "$percent%",
              textAlign: TextAlign.right,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}

class PersonalizedPlanScreen extends StatelessWidget {
  final PersonalizedPlan plan;

  const PersonalizedPlanScreen({super.key, required this.plan});


  static const List<String> _stressLabels = [
    "Low",
    "Mild",
    "Moderate",
    "High",
    "Very High",
  ];

  static const Map<String, String> _goalTips = {
    "Improve Digestion":
        "Eat at regular times, sip warm water through the day and add a pinch of ginger or cumin to meals.",
    "Reduce Pain":
        "Keep joints warm and moving with gentle daily stretches; turmeric with warm milk can be soothing.",
    "Increase Energy":
        "Get morning sunlight, avoid heavy meals at midday and practise Surya Namaskar after waking.",
    "Manage Stress":
        "Set aside 10 minutes a day for slow breathing or meditation and keep a fixed bedtime.",
    "Better Sleep":
        "Have a light early dinner, avoid screens an hour before bed and try warm milk with nutmeg.",
    "Boost Immunity":
        "Include Tulsi, turmeric and seasonal fruits; sleep well and stay active every day.",
    "Skin Health":
        "Drink enough water, favour fresh fruits and vegetables and avoid very oily or spicy food.",
    "Weight Management":
        "Prefer light, warm, freshly cooked meals, avoid snacking late and walk after meals.",
    "General Wellness":
        "Follow a steady daily routine with balanced meals, movement and enough rest.",
  };

  static const Map<String, Map<String, dynamic>> _doshaInfo = {
    'Vata': {
      'elements': 'Air + Space',
      'description':
          'Vata types are quick, creative and energetic. When out of balance, Vata can show up as dryness, anxiety, irregular digestion and disturbed sleep.',
      'diet': [
        'Favour warm, cooked, moist and grounding foods',
        'Use healthy oils and ghee; prefer sweet, sour and salty tastes',
        'Limit raw, cold, dry and very light foods',
      ],
      'lifestyle': [
        'Keep a regular daily routine for meals and sleep',
        'Stay warm and do a daily warm-oil self-massage (Abhyanga)',
        'Make time for rest and calming activities',
      ],
      'yoga': [
        'Tadasana (Mountain Pose)',
        'Vrikshasana (Tree Pose)',
        'Slow, grounding breathing (Nadi Shodhana)',
      ],
    },
    'Pitta': {
      'elements': 'Fire + Water',
      'description':
          'Pitta types are focused, driven and sharp. When out of balance, Pitta can show up as irritability, acidity, inflammation and overheating.',
      'diet': [
        'Favour cooling foods such as cucumber, melons and leafy greens',
        'Prefer sweet, bitter and astringent tastes',
        'Limit spicy, fried, sour and very salty foods',
      ],
      'lifestyle': [
        'Avoid excessive heat and midday sun',
        'Balance work with leisure; avoid skipping meals',
        'Spend time in nature and near water',
      ],
      'yoga': [
        'Bhujangasana (Cobra Pose)',
        'Cooling breath (Sheetali Pranayama)',
        'Gentle forward bends',
      ],
    },
    'Kapha': {
      'elements': 'Earth + Water',
      'description':
          'Kapha types are calm, steady and caring. When out of balance, Kapha can show up as sluggishness, weight gain, congestion and low motivation.',
      'diet': [
        'Favour light, warm and dry foods with plenty of vegetables',
        'Prefer pungent, bitter and astringent tastes; use warming spices',
        'Limit heavy, oily, sweet and cold foods',
      ],
      'lifestyle': [
        'Stay active with regular, vigorous exercise',
        'Wake up early and avoid daytime naps',
        'Seek variety and new experiences',
      ],
      'yoga': [
        'Adho Mukha Svanasana (Downward Dog)',
        'Surya Namaskar (Sun Salutation)',
        'Energising breath (Kapalabhati)',
      ],
    },
  };

  @override
  Widget build(BuildContext context) {
    final result = plan.result;
    final dominant = result.dominant;
    final info = _doshaInfo[dominant]!;
    final doshaColor = doshaColors[dominant]!;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Your Personalized Plan"),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🌿 Dominant dosha
              Container(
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
                      blurRadius: 14,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: -20,
                      top: -20,
                      child: Icon(Icons.spa,
                          size: 120,
                          color: Colors.white.withValues(alpha: 0.07)),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          const Text(
                            "Your Prakriti",
                            style: TextStyle(
                              fontSize: 14,
                              letterSpacing: 1.2,
                              color: AppColors.saffronLight,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            dominant.toUpperCase(),
                            style: Theme.of(context)
                                .textTheme
                                .displaySmall
                                ?.copyWith(
                                  color: Colors.white,
                                  letterSpacing: 4,
                                ),
                          ),
                          Text(
                            info['elements'],
                            style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.8)),
                          ),
                          const SizedBox(height: 18),
                          Container(
                            padding: const EdgeInsets.fromLTRB(14, 8, 14, 8),
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: DoshaBars(result: result),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            "Created ${DateFormat('d MMM yyyy, h:mm a').format(plan.createdAt)}",
                            style: TextStyle(
                                fontSize: 12,
                                color: Colors.white.withValues(alpha: 0.7)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),
              const SectionHeader(title: "Your Focus", icon: Icons.flag_outlined),
              _bulletList([
                if (plan.goal != null)
                  "Goal – ${plan.goal}: ${_goalTips[plan.goal]}",
                "Stress level – ${_stressLabels[plan.stressLevel]}: ${plan.stressLevel >= 3 ? "practise slow breathing (Anulom Vilom) twice a day and keep a calm evening routine." : "keep up your current routine and short daily meditation."}",
                if (plan.dietPrefs.isNotEmpty)
                  "Diet preferences – ${plan.dietPrefs.join(", ")}: choose the tips below that fit these preferences.",
              ], AppColors.saffron),

              const SizedBox(height: 28),
              SectionHeader(
                  title: "About $dominant", icon: Icons.self_improvement),
              const SizedBox(height: 12),
              AyurCard(
                color: doshaColor.withValues(alpha: 0.08),
                child: Text(
                  info['description'],
                  style: const TextStyle(fontSize: 15, height: 1.6),
                ),
              ),

              const SizedBox(height: 28),
              const SectionHeader(title: "Diet Tips", icon: Icons.restaurant),
              _bulletList(info['diet'], AppColors.kapha),

              const SizedBox(height: 28),
              const SectionHeader(
                  title: "Lifestyle", icon: Icons.wb_sunny_outlined),
              _bulletList(info['lifestyle'], AppColors.saffron),

              const SizedBox(height: 28),
              const SectionHeader(title: "Recommended Yoga", icon: Icons.spa),
              _bulletList(info['yoga'], AppColors.primary),

              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.saffronLight.withValues(alpha: 0.6),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.info_outline,
                        size: 18, color: AppColors.terracotta),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        "This report is for general wellness guidance only and is not a medical diagnosis. Please consult an Ayurvedic practitioner for personalised advice.",
                        style: TextStyle(fontSize: 12, color: AppColors.text),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.check),
                  label: const Text("Done"),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  Widget _bulletList(List<String> points, Color iconColor) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: AyurCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: points
              .map(
                (p) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.eco, color: iconColor, size: 18),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          p,
                          style: const TextStyle(fontSize: 15, height: 1.45),
                        ),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}
