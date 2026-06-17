import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/widgets/glass_container.dart';
import '../../domain/entities/word_entity.dart';

/// A single saved word, rendered as a frosted glass card with a colored
/// initial-letter avatar, the word + translation chip on top, and the
/// meaning below. Index is used purely to stagger the entrance animation.
class WordCard extends StatelessWidget {
  final WordEntity word;
  final int index;

  const WordCard({super.key, required this.word, required this.index});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final avatarColor = _avatarColorFor(word.word);

    return GlassContainer(
      padding: const EdgeInsets.all(AppDimens.space16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: avatarColor.withOpacity(0.18),
            child: Text(
              word.word.isNotEmpty ? word.word[0].toUpperCase() : '?',
              style: TextStyle(
                color: avatarColor,
                fontWeight: FontWeight.w700,
                fontSize: 18,
              ),
            ),
          ),
          const SizedBox(width: AppDimens.space16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(word.word, style: theme.textTheme.titleMedium),
                    ),
                    _TranslationChip(text: word.translation),
                  ],
                ),
                const SizedBox(height: AppDimens.space4),
                Text(
                  word.meaning,
                  style: theme.textTheme.bodyMedium,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    )
        .animate(delay: Duration(milliseconds: 40 * index))
        .fadeIn(duration: AppDimens.animMedium)
        .slideY(begin: 0.08, end: 0, curve: Curves.easeOutCubic);
  }

  Color _avatarColorFor(String word) {
    const palette = [AppColors.coral, AppColors.breeze, AppColors.sun];
    final index = word.isEmpty ? 0 : word.codeUnitAt(0) % palette.length;
    return palette[index];
  }
}

class _TranslationChip extends StatelessWidget {
  final String text;
  const _TranslationChip({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: AppColors.breeze.withOpacity(0.14),
        borderRadius: BorderRadius.circular(AppDimens.radiusPill),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: AppColors.breezeDark,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }
}
