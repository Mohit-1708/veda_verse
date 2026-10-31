/// Result of a Prakriti (Dosha) assessment.
/// Each share is between 0 and 1 and the three add up to 1.
class DoshaResult {
  final double vata;
  final double pitta;
  final double kapha;

  const DoshaResult({
    required this.vata,
    required this.pitta,
    required this.kapha,
  });

  Map<String, double> get shares => {
        'Vata': vata,
        'Pitta': pitta,
        'Kapha': kapha,
      };

  /// The dosha with the highest share.
  String get dominant =>
      shares.entries.reduce((a, b) => b.value > a.value ? b : a).key;

  Map<String, dynamic> toJson() => {
        'vata': vata,
        'pitta': pitta,
        'kapha': kapha,
      };

  factory DoshaResult.fromJson(Map<String, dynamic> json) => DoshaResult(
        vata: (json['vata'] as num).toDouble(),
        pitta: (json['pitta'] as num).toDouble(),
        kapha: (json['kapha'] as num).toDouble(),
      );
}

/// Turns quiz answers into a [DoshaResult].
///
/// [answers] has one entry per question, in question order:
/// 0 = option A (Vata), 1 = option B (Pitta), 2 = option C (Kapha).
///
/// To use an ML model, add a class that implements this interface,
/// load the model in it, and return it from [DoshaPredictor.create].
abstract class DoshaPredictor {
  Future<DoshaResult> predict(List<int> answers);

  static DoshaPredictor create() => ScoreDoshaPredictor();
}

/// Temporary predictor until the ML model is added: counts how many
/// answers fall on each dosha, as in the standard Prakriti questionnaire.
class ScoreDoshaPredictor implements DoshaPredictor {
  @override
  Future<DoshaResult> predict(List<int> answers) async {
    final counts = [0, 0, 0];
    for (final answer in answers) {
      counts[answer]++;
    }
    final total = answers.length;
    return DoshaResult(
      vata: counts[0] / total,
      pitta: counts[1] / total,
      kapha: counts[2] / total,
    );
  }
}
