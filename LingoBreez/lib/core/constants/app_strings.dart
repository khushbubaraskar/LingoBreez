/// Centralized user-facing copy.
///
/// Keeping strings here (instead of inline in widgets) makes the UX voice
/// consistent and is the first step toward localization later.
class AppStrings {
  AppStrings._();

  // App
  static const String appName = 'LingoBreeze';
  static const String myVocabulary = 'My Vocabulary';
  static const String tagline = 'Catch a word, keep it forever.';

  // Empty state
  static const String emptyTitle = "You haven't saved any words yet";
  static const String emptySubtitle =
      'Add your first word and start building your personal phrasebook.';
  static const String addFirstWord = 'Add Your First Word';

  // Error state
  static const String errorTitle = "Couldn't load your words";
  static const String errorSubtitle =
      'Check your connection and give it another try.';
  static const String retry = 'Try Again';

  // Search
  static const String searchHint = 'Search your words';

  // Add word sheet
  static const String addWordTitle = 'Add a New Word';
  static const String fieldWord = 'Word';
  static const String fieldWordHint = 'e.g. Apple';
  static const String fieldMeaning = 'Meaning';
  static const String fieldMeaningHint = 'e.g. A fruit';
  static const String fieldTranslation = 'Translation';
  static const String fieldTranslationHint = 'e.g. Manzana';
  static const String saveWord = 'Save Word';
  static const String requiredField = 'This field is required';

  // Feedback
  static const String wordSavedSuccess = 'Word saved to your vocabulary';
  static const String wordSaveFailed = "Couldn't save word. Please retry.";

  // Misc
  static const String refreshing = 'Refreshing…';
  static const String wordsCount = 'words saved';
}
