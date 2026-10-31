import 'package:flutter/material.dart';
import '../services/dosha_predictor.dart';
import '../services/report_storage.dart';
import '../theme/app_theme.dart';
import '../widgets/ayur_ui.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int currentQuestionIndex = 0;
  final Map<int, String> selectedAnswers = {};
  final DoshaPredictor _predictor = DoshaPredictor.create();
  bool _isSubmitting = false;

 final List<Map<String, dynamic>> questions = [
  {
    "question": "Body Frame",
    "options": ["Thin/Lanky", "Medium", "Well Built"],
  },
  {
    "question": "Type of Hair",
    "options": ["Dry/Splits", "Normal/Thin", "Greasy/Heavy"],
  },
  {
    "question": "Color of Hair",
    "options": ["Pale Brown", "Red/Brown", "Jet Black"],
  },
  {
    "question": "Skin",
    "options": ["Dry/Rough", "Soft/Sweating/Acne", "Moist/Greasy"],
  },
  {
    "question": "Complexion",
    "options": ["Dark/Blackish", "Pink/Red", "Glowing/White"],
  },
  {
    "question": "Body Weight",
    "options": ["Low/Hard to gain", "Medium/Easily changes", "Overweight/Hard to lose"],
  },
  {
    "question": "Nails",
    "options": ["Blackish/Brittle", "Reddish/Small", "Bluish/Smooth"],
  },
  {
    "question": "Teeth",
    "options": ["Irregular/Blackish", "Medium/Yellowish", "Large/Shining White"],
  },
  {
    "question": "Pace of Work",
    "options": ["Fast/Hurry", "Medium/Energetic", "Slow/Steady"],
  },
  {
    "question": "Mental Activity",
    "options": ["Quick/Restless", "Smart/Aggressive", "Calm/Stable"],
  },
  {
    "question": "Memory",
    "options": ["Short term bad", "Good", "Long term is best"],
  },
  {
    "question": "Grasping Power",
    "options": ["Grasps quickly/Forgets quickly", "Grasps quickly/Good memory", "Grasps late/Retains long"],
  },
  {
    "question": "Sleep Pattern",
    "options": ["Interrupted/Less", "Moderate", "Sleepy/Lazy"],
  },
  {
    "question": "Weather Intolerance",
    "options": ["Aversion to Cold", "Aversion to Heat", "Aversion to Moist/Cool"],
  },
  {
    "question": "Reactions Under Stress",
    "options": ["Anxiety/Worry", "Anger/Aggression", "Calm/Depressive"],
  },
  {
    "question": "Mood",
    "options": ["Changes quickly/Mood swings", "Changes slowly", "Stable/Constant"],
  },
  {
    "question": "Eating Habit",
    "options": ["Eats quickly/Without chewing", "Eats at a moderate speed", "Chews food properly"],
  },
  {
    "question": "Hunger",
    "options": ["Irregular/Any Time", "Sudden/Sharp hunger", "Can skip meal easily"],
  },
  {
    "question": "Body Temperature",
    "options": ["Less than Normal/Cold Hands/Feet", "Normal/Hot Hands/Forehead", "Heavy/Slightly cold Hands/Feet"],
  },
  {
    "question": "Joints",
    "options": ["Weak/Pain on movement", "Healthy with Optimal Strength", "Heavy/Weight Bearing"],
  },
  {
    "question": "Nature",
    "options": ["Timid/Fearful", "Egoistic/Impatient", "Forgiving/Peaceful"],
  },
  {
    "question": "Body Energy",
    "options": ["Low by Evening/Fatigues easily", "Moderate/Optimal after medium work", "Excellent Energy Throughout"],
  },
  {
    "question": "Eyeball",
    "options": ["Unsteady/Fast moving", "Moving slowly", "Steady"],
  },
  {
    "question": "Quality of Voice",
    "options": ["Rough/Broken words", "Fast/Commanding", "Soft and Deep"],
  },
  {
    "question": "Dreams",
    "options": ["Sky/Flying/Confusion", "Fire/Light/Violence", "Water/Gardens/Relationships"],
  },
  {
    "question": "Social Relations",
    "options": ["Less friends/Solitude", "Good No. of Friends", "Love to Socialize/Longer Lasting"],
  },
  {
    "question": "Wealth",
    "options": ["Spends without thinking", "Saves but Prefers Valuables", "Prefers More Savings"],
  },
  {
    "question": "Bowel Movements",
    "options": ["Dry/Hard/Scanty", "Soft/Yellowish/Loose", "Heavy/Thick/Sticky"],
  },
  {
    "question": "Walking Pace",
    "options": ["Quick/Fast/Long steps", "Average/Steady", "Slow with Short Steps"],
  },
  {
    "question": "Communication Skills",
    "options": ["Fast/Irrelevant talk", "Good/Representative skills", "Authoritative/Little speech"],
  },
];


  void nextQuestion() {
    final selected = selectedAnswers[currentQuestionIndex];

    // ✅ Block navigation if user hasn't selected anything
    if (selected == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please select an answer before proceeding."),
          backgroundColor: AppColors.terracotta,
          behavior: SnackBarBehavior.floating,
          duration: Duration(seconds: 2),
        ),
      );
      return;
    }

    if (currentQuestionIndex < questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
      });
    }
  }

  void prevQuestion() {
    if (currentQuestionIndex > 0) {
      setState(() {
        currentQuestionIndex--;
      });
    }
  }

  void selectAnswer(String option) {
    setState(() {
      selectedAnswers[currentQuestionIndex] = option;
    });
  }

  Future<void> submitQuiz() async {
    if (selectedAnswers.length < questions.length) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please answer all questions before submitting."),
          backgroundColor: AppColors.terracotta,
        ),
      );
      return;
    }

    setState(() => _isSubmitting = true);

    // Answers as 0 (A), 1 (B), 2 (C), in question order.
    final answers = List.generate(
      questions.length,
      (i) => selectedAnswers[i]!.codeUnitAt(0) - 'A'.codeUnitAt(0),
    );
    final result = await _predictor.predict(answers);
    final saved = SavedDoshaResult(result: result, takenAt: DateTime.now());
    await ReportStorage.saveDoshaResult(saved);

    if (!mounted) return;
    // Close the quiz and hand the result back to the Report screen.
    Navigator.pop(context, saved);
  }

  @override
  Widget build(BuildContext context) {
    final currentQ = questions[currentQuestionIndex];
    final selected = selectedAnswers[currentQuestionIndex];
    final isLast = currentQuestionIndex == questions.length - 1;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Dosha Quiz"),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Question Number and progress
              Row(
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.saffronLight,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      "Q${currentQuestionIndex + 1}/${questions.length}",
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: AppColors.terracotta,
                      ),
                    ),
                  ),
                  const Spacer(),
                  const Text(
                    "Prakriti Assessment",
                    style: TextStyle(color: AppColors.textMuted, fontSize: 13),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: LinearProgressIndicator(
                  value: (currentQuestionIndex + 1) / questions.length,
                  minHeight: 6,
                ),
              ),
              const SizedBox(height: 24),

              // Question Text
              AyurCard(
                color: AppColors.primaryLight,
                padding:
                    const EdgeInsets.symmetric(vertical: 24, horizontal: 18),
                child: Column(
                  children: [
                    const Icon(Icons.spa, color: AppColors.primary, size: 28),
                    const SizedBox(height: 10),
                    Text(
                      currentQ["question"],
                      textAlign: TextAlign.center,
                      style:
                          Theme.of(context).textTheme.headlineSmall?.copyWith(
                                color: AppColors.primaryDark,
                              ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Options
              ...List.generate(currentQ["options"].length, (i) {
                final optionLetter = String.fromCharCode(65 + i); // A, B, C
                final optionText = currentQ["options"][i];
                final isSelected = selected == optionLetter;

                return GestureDetector(
                  onTap: () => selectAnswer(optionLetter),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.symmetric(vertical: 7),
                    padding: const EdgeInsets.symmetric(
                        vertical: 14, horizontal: 16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: isSelected ? AppColors.primary : AppColors.surface,
                      border: Border.all(
                        color: isSelected ? AppColors.primary : AppColors.sand,
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.primaryDark
                              .withValues(alpha: isSelected ? 0.2 : 0.05),
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 16,
                          backgroundColor: isSelected
                              ? AppColors.saffron
                              : AppColors.saffronLight,
                          child: Text(
                            optionLetter,
                            style: TextStyle(
                              color: isSelected
                                  ? Colors.white
                                  : AppColors.terracotta,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Text(
                            optionText,
                            style: TextStyle(
                              fontSize: 16,
                              color: isSelected ? Colors.white : AppColors.text,
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.normal,
                            ),
                          ),
                        ),
                        if (isSelected)
                          const Icon(Icons.check_circle,
                              color: AppColors.saffronLight, size: 20),
                      ],
                    ),
                  ),
                );
              }),
            ],
          ),
        ),
      ),

      // Navigation Buttons
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          decoration: const BoxDecoration(
            color: AppColors.surface,
            border: Border(top: BorderSide(color: AppColors.sand)),
          ),
          child: Row(
            children: [
              OutlinedButton.icon(
                onPressed: currentQuestionIndex == 0 ? null : prevQuestion,
                icon: const Icon(Icons.arrow_back_ios_new, size: 16),
                label: const Text("Back"),
                style: OutlinedButton.styleFrom(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                ),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: _isSubmitting
                    ? null
                    : isLast
                        ? submitQuiz
                        : nextQuestion,
                style: ElevatedButton.styleFrom(
                  backgroundColor: isLast ? AppColors.saffron : null,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(isLast ? "Submit" : "Next"),
                    const SizedBox(width: 6),
                    Icon(
                      isLast ? Icons.check : Icons.arrow_forward_ios_rounded,
                      size: 16,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
