import '../constants/app_strings.dart';

/// Small, pure validator functions shared across forms.
/// Kept framework-agnostic (no BuildContext) so they're trivially testable.
class Validators {
  Validators._();

  static String? requiredField(String? value) {
    if (value == null || value.trim().isEmpty) {
      return AppStrings.requiredField;
    }
    return null;
  }
}
