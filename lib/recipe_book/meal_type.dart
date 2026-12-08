import '../reusable_widgets/has_label.dart';

/// Recipe Book filter categories.
enum MealType implements HasLabel {
  breakfast('Breakfast'),
  lunch('Lunch'),
  dinner('Dinner'),
  snack('Snacks');

  const MealType(this.label);

  @override
  final String label;
}
