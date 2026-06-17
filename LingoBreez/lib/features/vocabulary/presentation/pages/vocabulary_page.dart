import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_dimens.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/app_background.dart';
import '../providers/vocabulary_providers.dart';
import '../widgets/add_word_sheet.dart';
import '../widgets/empty_vocabulary_view.dart';
import '../widgets/error_vocabulary_view.dart';
import '../widgets/vocabulary_loading_list.dart';
import '../widgets/vocabulary_search_bar.dart';
import '../widgets/word_card.dart';

/// The single screen this assignment asks for. Kept intentionally thin —
/// it composes already-tested widgets and reads one derived provider
/// ([filteredWordsProvider]) rather than holding any state itself.
class VocabularyPage extends ConsumerWidget {
  const VocabularyPage({super.key});

  Future<void> _onRefresh(WidgetRef ref) async {
    try {
      await ref.refresh(savedWordsProvider.future);
    } catch (_) {
      // Errors already surface through the AsyncValue the UI is watching.
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final wordsAsync = ref.watch(filteredWordsProvider);
    final totalCount = ref.watch(savedWordsProvider).valueOrNull?.length ?? 0;

    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      floatingActionButton: FloatingActionButton(
        onPressed: () => AddWordSheet.show(context),
        child: const Icon(Icons.add_rounded),
      ),
      body: AppBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppDimens.space20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: AppDimens.space8),
                Text(AppStrings.myVocabulary, style: Theme.of(context).textTheme.displayLarge),
                if (totalCount > 0)
                  Padding(
                    padding: const EdgeInsets.only(top: AppDimens.space4),
                    child: Text(
                      '$totalCount ${AppStrings.wordsCount}',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                const SizedBox(height: AppDimens.space16),
                if (totalCount > 0) const VocabularySearchBar(),
                const SizedBox(height: AppDimens.space16),
                Expanded(
                  child: wordsAsync.when(
                    loading: () => const VocabularyLoadingList(),
                    error: (error, _) => ErrorVocabularyView(
                      message: error.toString(),
                      onRetry: () => ref.invalidate(savedWordsProvider),
                    ),
                    data: (words) {
                      if (words.isEmpty && totalCount == 0) {
                        return EmptyVocabularyView(
                          onAddWord: () => AddWordSheet.show(context),
                        );
                      }
                      if (words.isEmpty) {
                        // Search produced no matches, but the user does
                        // have saved words — different message than the
                        // true empty state.
                        return Center(
                          child: Text(
                            'No words match your search.',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        );
                      }
                      return RefreshIndicator(
                        onRefresh: () => _onRefresh(ref),
                        color: Theme.of(context).colorScheme.primary,
                        child: ListView.separated(
                          padding: const EdgeInsets.only(bottom: AppDimens.space48),
                          itemCount: words.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: AppDimens.space12),
                          itemBuilder: (context, index) =>
                              WordCard(word: words[index], index: index),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
