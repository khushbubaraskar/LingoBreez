import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/word_entity.dart';
import '../repositories/word_repository.dart';

/// Validates input, then asks the repository to persist a new word.
/// Validation lives here (domain) rather than in the widget, so the same
/// business rule applies no matter which UI calls it.
class SaveWordUseCase {
  final WordRepository repository;
  const SaveWordUseCase(this.repository);

  Future<Either<Failure, WordEntity>> call({
    required String word,
    required String meaning,
    required String translation,
  }) async {
    if (word.trim().isEmpty || meaning.trim().isEmpty || translation.trim().isEmpty) {
      return const Left(ValidationFailure('All fields are required.'));
    }
    return repository.saveWord(
      word: word.trim(),
      meaning: meaning.trim(),
      translation: translation.trim(),
    );
  }
}
