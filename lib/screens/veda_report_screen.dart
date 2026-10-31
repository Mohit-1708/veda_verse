import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:veda_verse/screens/personalized_plan_screen.dart';
import 'package:veda_verse/screens/quiz_screen.dart';
import 'package:veda_verse/services/report_storage.dart';
import '../theme/app_theme.dart';
import '../widgets/ayur_ui.dart';

class VedaReportScreen extends StatefulWidget {
  const VedaReportScreen({super.key});

  @override
  State<VedaReportScreen> createState() => _VedaReportScreenState();
}

class _VedaReportScreenState extends State<VedaReportScreen> {
  final List<File> _mediaFiles = [];

  double _stressLevel = 2;
  final List<String> _selectedDietPrefs = [];
  String? _selectedGoal;

  final List<String> _dietPrefs = [
    "Vegan",
    "Vegetarian",
    "Gluten-Free",
    "Dairy-Free",
    "Organic",
    "Processed-Free"
  ];
  final List<String> _goals = [
    "Improve Digestion",
    "Reduce Pain",
    "Increase Energy",
    "Manage Stress",
    "Better Sleep",
    "Boost Immunity",
    "Skin Health",
    "Weight Management",
    "General Wellness"
  ];

  Future<void> _pickMedia(ImageSource source) async {
    final picked = await ImagePicker().pickImage(source: source);
    if (picked != null) {
      setState(() => _mediaFiles.add(File(picked.path)));
    }
  }

  void _removeMedia(int index) {
    setState(() => _mediaFiles.removeAt(index));
  }

  SavedDoshaResult? _doshaResult;
  PersonalizedPlan? _lastPlan;

  @override
  void initState() {
    super.initState();
    _loadSavedReports();
  }

  Future<void> _loadSavedReports() async {
    final doshaResult = await ReportStorage.loadDoshaResult();
    final lastPlan = await ReportStorage.loadPlan();
    if (!mounted) return;
    setState(() {
      _doshaResult = doshaResult;
      _lastPlan = lastPlan;
    });
  }

  Future<void> _openQuiz() async {
    final saved = await Navigator.push<SavedDoshaResult>(
      context,
      MaterialPageRoute(builder: (context) => const QuizScreen()),
    );
    if (saved != null && mounted) {
      setState(() => _doshaResult = saved);
    }
  }

  Future<void> _getPersonalizedPlan() async {
    if (_doshaResult == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Please take the Dosha quiz first."),
          backgroundColor: AppColors.terracotta,
        ),
      );
      return;
    }

    final plan = PersonalizedPlan(
      result: _doshaResult!.result,
      stressLevel: _stressLevel.toInt(),
      dietPrefs: List.of(_selectedDietPrefs),
      goal: _selectedGoal,
      createdAt: DateTime.now(),
    );
    await ReportStorage.savePlan(plan);
    if (!mounted) return;
    setState(() => _lastPlan = plan);
    _openPlan(plan);
  }

  void _openPlan(PersonalizedPlan plan) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PersonalizedPlanScreen(plan: plan),
      ),
    );
  }

  Widget _doshaResultCard(SavedDoshaResult saved) {
    final dominant = saved.result.dominant;
    return AyurCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: doshaColors[dominant]!.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.spa, color: doshaColors[dominant], size: 22),
              ),
              const SizedBox(width: 12),
              const Text(
                "Your Prakriti: ",
                style: TextStyle(fontSize: 15, color: AppColors.textMuted),
              ),
              Text(
                dominant.toUpperCase(),
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: 22,
                      letterSpacing: 1.5,
                      color: doshaColors[dominant],
                    ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          DoshaBars(result: saved.result),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                child: Text(
                  "Taken ${DateFormat('d MMM yyyy').format(saved.takenAt)}",
                  style:
                      const TextStyle(fontSize: 12, color: AppColors.textMuted),
                ),
              ),
              TextButton.icon(
                onPressed: _openQuiz,
                icon: const Icon(Icons.refresh, size: 18),
                label: const Text("Retake Quiz"),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(18, 14, 18, 24),
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 8),
                  Center(
                    child: Column(
                      children: [
                        Text(
                          "Wellness Report",
                          style: Theme.of(context)
                              .textTheme
                              .headlineMedium
                              ?.copyWith(color: AppColors.primaryDark),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          "Know your nature · Restore your balance",
                          style: TextStyle(
                              color: AppColors.textMuted, fontSize: 13),
                        ),
                        const SizedBox(height: 10),
                        const OrnamentDivider(width: 100),
                      ],
                    ),
                  ),

                  const SizedBox(height: 26),
                  // 🌱 Section 1: What's Your Dosha?
                  const SectionHeader(
                    title: "What's Your Dosha?",
                    subtitle: "Share your current health concerns & goals.",
                    icon: Icons.spa,
                  ),
                  const SizedBox(height: 14),
                  if (_doshaResult != null)
                    _doshaResultCard(_doshaResult!)
                  else
                    AyurCard(
                      color: AppColors.primaryLight,
                      child: Column(
                        children: [
                          const Text(
                            "Discover your Prakriti — your unique balance of Vata, Pitta and Kapha — with a short 30-question quiz.",
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 14, height: 1.5),
                          ),
                          const SizedBox(height: 14),
                          ElevatedButton.icon(
                            onPressed: _openQuiz,
                            icon: const Icon(Icons.self_improvement, size: 26),
                            label: const Text(
                              "Let's Check It",
                              style: TextStyle(fontSize: 17),
                            ),
                          ),
                        ],
                      ),
                    ),

                  const SizedBox(height: 28),
                  // 📸 Section 2: Add Visual Insights
                  const SectionHeader(
                    title: "Add Visual Insights",
                    subtitle: "Photos can help us understand better.",
                    icon: Icons.photo_camera_outlined,
                  ),
                  const SizedBox(height: 14),

                  AyurCard(
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Expanded(
                              child: _mediaButton(Icons.camera_alt,
                                  "Take Photo", AppColors.primary,
                                  () => _pickMedia(ImageSource.camera)),
                            ),
                            Expanded(
                              child: _mediaButton(Icons.photo_library,
                                  "Upload", AppColors.saffron,
                                  () => _pickMedia(ImageSource.gallery)),
                            ),
                            Expanded(
                              child: _mediaButton(Icons.videocam,
                                  "Record Video", AppColors.textMuted, () {}),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _mediaFiles.isEmpty
                            ? const Text(
                                "Tap to add photos or videos",
                                style: TextStyle(color: AppColors.textMuted),
                              )
                            : SizedBox(
                                height: 90,
                                child: ListView.builder(
                                  scrollDirection: Axis.horizontal,
                                  itemCount: _mediaFiles.length,
                                  itemBuilder: (context, index) => Stack(
                                    children: [
                                      Container(
                                        margin: const EdgeInsets.all(6),
                                        width: 80,
                                        height: 80,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(14),
                                          border: Border.all(
                                              color: AppColors.sand, width: 2),
                                          image: DecorationImage(
                                            image:
                                                FileImage(_mediaFiles[index]),
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                      Positioned(
                                        right: 4,
                                        top: 4,
                                        child: GestureDetector(
                                          onTap: () => _removeMedia(index),
                                          child: Container(
                                            decoration: const BoxDecoration(
                                              color: AppColors.terracotta,
                                              shape: BoxShape.circle,
                                            ),
                                            child: const Icon(Icons.close,
                                                color: Colors.white, size: 16),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 28),
                  // 🌿 Section 3: About You
                  const SectionHeader(
                    title: "About You",
                    subtitle: "Current Stress Level",
                    icon: Icons.favorite_border,
                  ),
                  const SizedBox(height: 14),

                  AyurCard(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final isWide = constraints.maxWidth > 700;
                        return Flex(
                          direction: isWide ? Axis.horizontal : Axis.vertical,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: isWide ? 1 : 0,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      const Text("🙂",
                                          style: TextStyle(fontSize: 20)),
                                      Expanded(
                                        child: Slider(
                                          value: _stressLevel,
                                          min: 0,
                                          max: 4,
                                          divisions: 4,
                                          onChanged: (v) =>
                                              setState(() => _stressLevel = v),
                                        ),
                                      ),
                                      const Text("😣",
                                          style: TextStyle(fontSize: 20)),
                                    ],
                                  ),
                                  Center(
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 14, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: AppColors.saffronLight,
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Text(
                                        [
                                          "Low",
                                          "Mild",
                                          "Moderate",
                                          "High",
                                          "Very High"
                                        ][_stressLevel.toInt()],
                                        style: const TextStyle(
                                            color: AppColors.terracotta,
                                            fontWeight: FontWeight.w700),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (isWide)
                              const SizedBox(width: 20)
                            else
                              const SizedBox(height: 20),
                            Expanded(
                              flex: isWide ? 1 : 0,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "Diet Preferences",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.primaryDark,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Wrap(
                                    spacing: 8,
                                    runSpacing: 8,
                                    children: _dietPrefs.map((pref) {
                                      final isSelected =
                                          _selectedDietPrefs.contains(pref);
                                      return ChoiceChip(
                                        label: Text(pref),
                                        labelStyle: TextStyle(
                                          color: isSelected
                                              ? Colors.white
                                              : AppColors.text,
                                          fontWeight: FontWeight.w500,
                                        ),
                                        selected: isSelected,
                                        onSelected: (sel) {
                                          setState(() {
                                            sel
                                                ? _selectedDietPrefs.add(pref)
                                                : _selectedDietPrefs
                                                    .remove(pref);
                                          });
                                        },
                                      );
                                    }).toList(),
                                  ),
                                  const SizedBox(height: 18),
                                  DropdownButtonFormField<String>(
                                    initialValue: _selectedGoal,
                                    isExpanded: true,
                                    decoration: const InputDecoration(
                                      labelText: "Primary Goal",
                                      prefixIcon: Icon(Icons.flag_outlined,
                                          color: AppColors.saffron),
                                    ),
                                    items: _goals
                                        .map((g) => DropdownMenuItem(
                                            value: g, child: Text(g)))
                                        .toList(),
                                    onChanged: (v) =>
                                        setState(() => _selectedGoal = v),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 30),
                  // 🌸 Footer
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.saffron,
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        elevation: 4,
                      ),
                      onPressed: _getPersonalizedPlan,
                      icon: const Icon(Icons.eco),
                      label: const Text(
                        "Get Personalized Plan",
                        style: TextStyle(fontSize: 18),
                      ),
                    ),
                  ),
                  if (_lastPlan != null)
                    Center(
                      child: TextButton.icon(
                        onPressed: () => _openPlan(_lastPlan!),
                        icon: const Icon(Icons.history, size: 18),
                        label: Text(
                          "View last plan (${DateFormat('d MMM, h:mm a').format(_lastPlan!.createdAt)})",
                        ),
                      ),
                    ),
                  const SizedBox(height: 4),
                  Center(
                    child: TextButton(
                      onPressed: () {},
                      child: const Text(
                        "Learn more about our AI suggestions",
                        style: TextStyle(color: AppColors.textMuted),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _mediaButton(
      IconData icon, String text, Color color, VoidCallback onTap) {
    return Column(
      children: [
        GestureDetector(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              shape: BoxShape.circle,
              border: Border.all(color: color.withValues(alpha: 0.4)),
            ),
            child: Icon(icon, color: color, size: 26),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          text,
          textAlign: TextAlign.center,
          maxLines: 2,
          style: const TextStyle(fontSize: 13, color: AppColors.text),
        ),
      ],
    );
  }
}
