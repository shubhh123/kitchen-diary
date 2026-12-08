import '../reusable_widgets/has_label.dart';

// Calibration choices for teaching a roti. Step 4 maps these to kcal.

enum FlourType implements HasLabel {
  atta('Whole wheat (atta)'),
  multigrain('Multigrain'),
  maida('Refined (maida)');

  const FlourType(this.label);

  @override
  final String label;
}

enum RotiSize implements HasLabel {
  small('Small'),
  medium('Medium'),
  large('Large');

  const RotiSize(this.label);

  @override
  final String label;
}
