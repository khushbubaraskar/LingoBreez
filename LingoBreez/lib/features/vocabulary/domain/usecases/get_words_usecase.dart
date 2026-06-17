import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/word_entity.dart';
import '../repositories/word_repository.dart';

/// Fetches the shared word catalog exposed by the Node `GET /words` API.
/// Used to power quick-pick suggestion chips in the Add Word sheet, per the
/// brief's "retrieve all words from the GET words API, then save it" flow.
class GetWordsUseCase {
  final WordRepository repository;
  const GetWordsUseCase(this.repository);

  Future<Either<Failure, List<WordEntity>>> call() {
    return repository.getWords();
  }
}
