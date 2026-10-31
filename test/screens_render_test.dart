import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:veda_verse/screens/consult_screen.dart';
import 'package:veda_verse/screens/home_screen.dart';
import 'package:veda_verse/screens/jadi_buti_detail_screen.dart';
import 'package:veda_verse/screens/personalized_plan_screen.dart';
import 'package:veda_verse/screens/profile_screen.dart';
import 'package:veda_verse/screens/quiz_screen.dart';
import 'package:veda_verse/screens/today_poses_detail_screen.dart';
import 'package:veda_verse/screens/veda_report_screen.dart';
import 'package:veda_verse/services/dosha_predictor.dart';
import 'package:veda_verse/services/report_storage.dart';

/// Renders each screen at a phone size and fails on layout overflow.
void main() {
  setUp(() {
    final files = <String, String>{};
    ReportStorage.readFile = (name) async => files[name];
    ReportStorage.writeFile = (name, contents) async => files[name] = contents;
  });

  final screens = <String, Widget>{
    'Home': const HomeScreen(),
    'Report': const VedaReportScreen(),
    'Quiz': const QuizScreen(),
    'Consult': const ConsultScreen(),
    'Profile': const ProfileScreen(),
    "Today's poses": const TodayPosesDetailScreen(),
    'Herb detail': const JadiButiDetailScreen(
      name: 'Tulsi (Holy Basil)',
      image: 'assets/images/tulsi.jpg',
      description: 'Tulsi is known for its powerful healing properties.',
    ),
    'Personalized plan': PersonalizedPlanScreen(
      plan: PersonalizedPlan(
        result: const DoshaResult(vata: 0.2, pitta: 0.5, kapha: 0.3),
        stressLevel: 3,
        dietPrefs: const ['Vegan'],
        goal: 'Better Sleep',
        createdAt: DateTime(2026, 10, 31),
      ),
    ),
  };

  for (final entry in screens.entries) {
    testWidgets('${entry.key} screen renders without overflow',
        (WidgetTester tester) async {
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 2.625;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(MaterialApp(home: entry.value));
      await tester.pump(const Duration(seconds: 3));

      expect(tester.takeException(), isNull);
    });
  }
}
