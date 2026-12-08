/// Anything that can be shown as a choice on screen.
///
/// Our option enums (FlourType, RotiSize, OilAmount, MealType) implement this,
/// so selector widgets can simply read `option.label`.
abstract class HasLabel {
  String get label;
}
