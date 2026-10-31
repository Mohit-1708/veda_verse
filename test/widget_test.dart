import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:veda_verse/screens/personalized_plan_screen.dart';
import 'package:veda_verse/screens/quiz_screen.dart';
import 'package:veda_verse/screens/veda_report_screen.dart';
import 'package:veda_verse/services/dosha_predictor.dart';
import 'package:veda_verse/services/report_storage.dart';

void main() {
  setUp(() {
    final files = <String, String>{};
    ReportStorage.readFile = (name) async => files[name];
    ReportStorage.writeFile = (name, contents) async => files[name] = contents;
  });

  testWidgets('Dosha quiz requires an answer before moving on',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: QuizScreen()));

    expect(find.text('Q1/30'), findsOneWidget);
    expect(find.text('Body Frame'), findsOneWidget);

    // Next without an answer stays on the first question.
    await tester.tap(find.text('Next'));
    await tester.pump();
    expect(find.text('Please select an answer before proceeding.'),
        findsOneWidget);
    expect(find.text('Q1/30'), findsOneWidget);

    // Selecting an answer allows moving to the next question.
    await tester.tap(find.text('Medium'));
    await tester.pump();
    await tester.tap(find.text('Next'));
    await tester.pump();
    expect(find.text('Q2/30'), findsOneWidget);
    expect(find.text('Type of Hair'), findsOneWidget);
  });

  testWidgets('Get Personalized Plan asks for the quiz first',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: VedaReportScreen()));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(find.text('Get Personalized Plan'), 200);
    await tester.tap(find.text('Get Personalized Plan'));
    await tester.pump();

    expect(find.text('Please take the Dosha quiz first.'), findsOneWidget);
    expect(find.byType(PersonalizedPlanScreen), findsNothing);
  });

  testWidgets(
      'Quiz result is saved on the Report screen and used for the plan',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: VedaReportScreen()));
    await tester.pumpAndSettle();

    await tester.tap(find.text("Let's Check It"));
    await tester.pumpAndSettle();

    // Answer B (Pitta) for every question, moving forward each time.
    for (var i = 1; i <= 30; i++) {
      expect(find.text('Q$i/30'), findsOneWidget);
      await tester.tap(find.text('B'));
      await tester.pump();
      await tester.tap(find.text(i == 30 ? 'Submit' : 'Next'));
      await tester.pumpAndSettle();
    }

    // The quiz is closed and the Report screen shows the saved result.
    expect(find.byType(QuizScreen), findsNothing);
    expect(find.text('PITTA'), findsOneWidget);
    expect(find.text('Retake Quiz'), findsOneWidget);
    final saved = await ReportStorage.loadDoshaResult();
    expect(saved!.result.dominant, 'Pitta');

    // Get Personalized Plan opens and saves the plan.
    await tester.scrollUntilVisible(find.text('Get Personalized Plan'), 200);
    await tester.tap(find.text('Get Personalized Plan'));
    await tester.pumpAndSettle();
    expect(find.byType(PersonalizedPlanScreen), findsOneWidget);
    expect(find.text('Your Personalized Plan'), findsOneWidget);
    final plan = await ReportStorage.loadPlan();
    expect(plan!.result.pitta, 1.0);
    expect(plan.stressLevel, 2);

    // Done goes back to the Report screen, which links to the saved plan.
    await tester.scrollUntilVisible(find.text('Done'), 200);
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(find.textContaining('View last plan'), findsOneWidget);
  });

  testWidgets('Saved quiz result is shown when the Report screen reopens',
      (WidgetTester tester) async {
    await ReportStorage.saveDoshaResult(SavedDoshaResult(
      result: const DoshaResult(vata: 0.6, pitta: 0.2, kapha: 0.2),
      takenAt: DateTime(2026, 10, 31),
    ));

    await tester.pumpWidget(const MaterialApp(home: VedaReportScreen()));
    await tester.pumpAndSettle();

    expect(find.text('VATA'), findsOneWidget);
    expect(find.text('60%'), findsOneWidget);
    expect(find.text("Let's Check It"), findsNothing);
  });

  test('Score predictor splits answers across the three doshas', () async {
    final result = await ScoreDoshaPredictor().predict([0, 0, 1, 2]);
    expect(result.vata, 0.5);
    expect(result.pitta, 0.25);
    expect(result.kapha, 0.25);
    expect(result.dominant, 'Vata');
  });
}
