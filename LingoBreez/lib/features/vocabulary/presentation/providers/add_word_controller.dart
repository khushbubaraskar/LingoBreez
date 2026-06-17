import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'repository_providers.dart';

/// Drives the submit button inside [AddWordSheet]. Modeled as its own
/// `AsyncValue<void>` (separate from [savedWordsProvider]) so a failed
/// save shows an inline/snackbar error without disturbing the list that's
/// already rendered behind the sheet.
class AddWordController extends AsyncNotifier<void> {
  @override
  Future<void> build() async {
    // No initial work — idle until [submit] is called.
  }

  Future<bool> submit({
    required String word,
    required String meaning,
    required String translation,
  }) async {
    state = const AsyncLoading();
    final useCase = ref.read(saveWordUseCaseProvider);
    final result = await useCase(
      word: word,
      meaning: meaning,
      translation: translation,
    );

    return result.fold(
      (failure) {
        state = AsyncError(failure, StackTrace.current);
        return false;
      },
      (_) {
        state = const AsyncData(null);
        return true;
      },
    );
  }
}

final addWordControllerProvider =
    AsyncNotifierProvider<AddWordController, void>(
  AddWordController.new,
);
