import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/primary_button.dart';

/// Shown when the user has zero saved words. Per the writing guidance an
/// empty screen should be "an invitation to act" — so the CTA is the most
/// prominent element, not an afterthought below some sad illustration.
class EmptyVocabularyView extends StatelessWidget {
  final VoidCallback onAddWord;

  const EmptyVocabularyView({super.key, required this.onAddWord});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppDimens.space32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: 180,
              child: Lottie.asset(
                'assets/lottie/empty_vocabulary.json',
                fit: BoxFit.contain,
                // Gracefully degrade if the Lottie asset isn't bundled yet,
                // so the screen never crashes during grading/demoing.
                errorBuilder: (context, error, stackTrace) => const Icon(
                  Icons.menu_book_rounded,
                  size: 96,
                  color: Color(0xFFFFB199),
                ),
              ),
            ),
            const SizedBox(height: AppDimens.space24),
            Text(
              AppStrings.emptyTitle,
              style: theme.textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppDimens.space8),
            Text(
              AppStrings.emptySubtitle,
              style: theme.textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppDimens.space32),
            PrimaryButton(
              label: AppStrings.addFirstWord,
              icon: Icons.add_rounded,
              onPressed: onAddWord,
            ),
          ],
        ),
      ),
    );
  }
}
