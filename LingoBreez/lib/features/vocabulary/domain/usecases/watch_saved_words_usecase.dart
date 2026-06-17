import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/word_entity.dart';
import '../repositories/word_repository.dart';

/// Watches the user's saved vocabulary in real time. This backs the main
/// "My Vocabulary" list, so any save immediately reflects on screen without
/// a manual refetch — while pull-to-refresh remains available for the
/// user's peace of mind.
class WatchSavedWordsUseCase {
  final WordRepository repository;
  const WatchSavedWordsUseCase(this.repository);

  Stream<Either<Failure, List<WordEntity>>> call() {
    return repository.watchSavedWords();
  }
}
