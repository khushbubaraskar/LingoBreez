import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/labeled_text_field.dart';
import '../../../../core/widgets/primary_button.dart';
import '../../domain/entities/word_entity.dart';
import '../providers/add_word_controller.dart';
import '../providers/vocabulary_providers.dart';
import 'catalog_suggestion_chips.dart';

/// The Create flow, implemented as a modal bottom sheet (one of the three
/// options the brief allows). Shows catalog suggestions from `GET /words`
/// up top, then a manual form for Word / Meaning / Translation underneath.
class AddWordSheet extends ConsumerStatefulWidget {
  const AddWordSheet({super.key});

  @override
  ConsumerState<AddWordSheet> createState() => _AddWordSheetState();

  /// Convenience opener so callers don't repeat showModalBottomSheet config.
  static Future<void> show(BuildContext context) {
    HapticFeedback.lightImpact();
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const AddWordSheet(),
    );
  }
}

class _AddWordSheetState extends ConsumerState<AddWordSheet> {
  final _formKey = GlobalKey<FormState>();
  final _wordController = TextEditingController();
  final _meaningController = TextEditingController();
  final _translationController = TextEditingController();
  WordEntity? _selectedSuggestion;

  @override
  void dispose() {
    _wordController.dispose();
    _meaningController.dispose();
    _translationController.dispose();
    super.dispose();
  }

  void _applySuggestion(WordEntity entity) {
    setState(() {
      _selectedSuggestion = entity;
      _wordController.text = entity.word;
      _meaningController.text = entity.meaning;
      _translationController.text = entity.translation;
    });
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final success = await ref.read(addWordControllerProvider.notifier).submit(
          word: _wordController.text,
          meaning: _meaningController.text,
          translation: _translationController.text,
        );

    if (!mounted) return;

    if (success) {
      HapticFeedback.mediumImpact();
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppStrings.wordSavedSuccess)),
      );
    } else {
      HapticFeedback.heavyImpact();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppStrings.wordSaveFailed)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final catalogAsync = ref.watch(catalogWordsProvider);
    final addState = ref.watch(addWordControllerProvider);
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        padding: const EdgeInsets.fromLTRB(
          AppDimens.space24,
          AppDimens.space12,
          AppDimens.space24,
          AppDimens.space24,
        ),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(AppDimens.radiusLarge),
          ),
        ),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: AppDimens.space16),
                    decoration: BoxDecoration(
                      color: theme.dividerColor,
                      borderRadius: BorderRadius.circular(AppDimens.radiusPill),
                    ),
                  ),
                ),
                Text(AppStrings.addWordTitle, style: theme.textTheme.headlineMedium),
                const SizedBox(height: AppDimens.space16),
                catalogAsync.when(
                  data: (words) => CatalogSuggestionChips(
                    words: words,
                    selected: _selectedSuggestion,
                    onSelected: _applySuggestion,
                  ),
                  loading: () => const SizedBox(
                    height: 38,
                    child: Center(
                      child: SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    ),
                  ),
                  error: (_, __) => const SizedBox.shrink(),
                ),
                const SizedBox(height: AppDimens.space20),
                LabeledTextField(
                  label: AppStrings.fieldWord,
                  hint: AppStrings.fieldWordHint,
                  controller: _wordController,
                  validator: Validators.requiredField,
                ),
                const SizedBox(height: AppDimens.space16),
                LabeledTextField(
                  label: AppStrings.fieldMeaning,
                  hint: AppStrings.fieldMeaningHint,
                  controller: _meaningController,
                  validator: Validators.requiredField,
                ),
                const SizedBox(height: AppDimens.space16),
                LabeledTextField(
                  label: AppStrings.fieldTranslation,
                  hint: AppStrings.fieldTranslationHint,
                  controller: _translationController,
                  validator: Validators.requiredField,
                  textInputAction: TextInputAction.done,
                ),
                const SizedBox(height: AppDimens.space32),
                PrimaryButton(
                  label: AppStrings.saveWord,
                  isLoading: addState.isLoading,
                  onPressed: _submit,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
