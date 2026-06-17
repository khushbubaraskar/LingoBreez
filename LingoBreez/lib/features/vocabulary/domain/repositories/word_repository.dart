import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/word_entity.dart';

/// Contract the domain layer depends on. The data layer provides the
/// concrete implementation ([WordRepositoryImpl]), which is how Clean
/// Architecture keeps the dependency arrow pointing inward — domain never
/// imports anything from `data/`.
abstract class WordRepository {
  /// Fetches the master word list from the GET /words API.
  Future<Either<Failure, List<WordEntity>>> getWords();

  /// Persists a single new word the user wants to save for later review.
  Future<Either<Failure, WordEntity>> saveWord({
    required String word,
    required String meaning,
    required String translation,
  });

  /// Streams the user's saved vocabulary from Firestore in real time.
  Stream<Either<Failure, List<WordEntity>>> watchSavedWords();
}
