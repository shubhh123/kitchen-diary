import '../reusable_widgets/has_label.dart';

/// Answers to "About how much oil or ghee went in?"
enum OilAmount implements HasLabel {
  little('A little (≤1 tsp)'),
  moderate('Moderate (1–2 tsp)'),
  generous('Generous (2+ tsp)');

  const OilAmount(this.label);

  @override
  final String label;
}
