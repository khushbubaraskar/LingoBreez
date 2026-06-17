import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/word_entity.dart';
import 'repository_providers.dart';

/// Live, real-time list of the user's saved vocabulary (Firestore-backed).
/// `AsyncValue` naturally gives us the loading / error / data states the
/// brief asks for, with zero extra state-machine code.
final savedWordsProvider = StreamProvider.autoDispose<List<WordEntity>>((ref) {
  final useCase = ref.watch(watchSavedWordsUseCaseProvider);
  return useCase().map((either) => either.fold(
        (failure) => throw failure, // surfaces as AsyncError in the UI
        (words) => words,
      ));
});

/// The shared word catalog from `GET /words`, used to power quick-pick
/// suggestion chips inside the Add Word sheet.
final catalogWordsProvider = FutureProvider.autoDispose<List<WordEntity>>((
  ref,
) async {
  final useCase = ref.watch(getWordsUseCaseProvider);
  final result = await useCase();
  return result.fold((failure) => throw failure, (words) => words);
});

/// Current text typed into the search bar on the My Vocabulary screen.
final searchQueryProvider = StateProvider.autoDispose<String>((ref) => '');

/// Derives the visible list by filtering [savedWordsProvider] with
/// [searchQueryProvider] — kept as its own provider so the page widget
/// stays purely declarative (no filtering logic inside `build`).
final filteredWordsProvider = Provider.autoDispose<AsyncValue<List<WordEntity>>>(
  (ref) {
    final wordsAsync = ref.watch(savedWordsProvider);
    final query = ref.watch(searchQueryProvider).trim().toLowerCase();

    return wordsAsync.whenData((words) {
      if (query.isEmpty) return words;
      return words
          .where((w) =>
              w.word.toLowerCase().contains(query) ||
              w.meaning.toLowerCase().contains(query) ||
              w.translation.toLowerCase().contains(query))
          .toList();
    });
  },
);
