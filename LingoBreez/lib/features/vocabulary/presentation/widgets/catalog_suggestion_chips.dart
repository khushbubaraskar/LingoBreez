import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../domain/entities/word_entity.dart';

/// Horizontal chip list of words pulled from the Node `GET /words` API.
/// Tapping a chip prefills the form below — this is the "retrieve from the
/// API, then save it" flow the brief describes, made tangible as a
/// one-tap shortcut rather than a hidden background fetch.
class CatalogSuggestionChips extends StatelessWidget {
  final List<WordEntity> words;
  final WordEntity? selected;
  final ValueChanged<WordEntity> onSelected;

  const CatalogSuggestionChips({
    super.key,
    required this.words,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    if (words.isEmpty) return const SizedBox.shrink();

    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: words.length,
        separatorBuilder: (_, __) => const SizedBox(width: AppDimens.space8),
        itemBuilder: (context, index) {
          final entity = words[index];
          final isSelected = entity.id == selected?.id;
          return ChoiceChip(
            label: Text(entity.word),
            selected: isSelected,
            onSelected: (_) {
              HapticFeedback.selectionClick();
              onSelected(entity);
            },
            selectedColor: AppColors.coral.withOpacity(0.16),
            backgroundColor: AppColors.surface,
            labelStyle: TextStyle(
              color: isSelected ? AppColors.coralDark : AppColors.inkMuted,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppDimens.radiusPill),
              side: BorderSide(
                color: isSelected ? AppColors.coral : AppColors.divider,
              ),
            ),
            showCheckmark: false,
          );
        },
      ),
    );
  }
}
