import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lingobreeze/core/error/failures.dart';
import 'package:lingobreeze/features/vocabulary/domain/entities/word_entity.dart';
import 'package:lingobreeze/features/vocabulary/domain/repositories/word_repository.dart';
import 'package:lingobreeze/features/vocabulary/domain/usecases/save_word_usecase.dart';

/// Fake repository — no mocking framework needed for a contract this small.
class _FakeWordRepository implements WordRepository {
  bool saveWordCalled = false;

  @override
  Future<Either<Failure, WordEntity>> saveWord({
    required String word,
    required String meaning,
    required String translation,
  }) async {
    saveWordCalled = true;
    return Right(
      WordEntity(id: '1', word: word, meaning: meaning, translation: translation),
    );
  }

  @override
  Future<Either<Failure, List<WordEntity>>> getWords() async => const Right([]);

  @override
  Stream<Either<Failure, List<WordEntity>>> watchSavedWords() => const Stream.empty();
}

void main() {
  group('SaveWordUseCase', () {
    late _FakeWordRepository repository;
    late SaveWordUseCase useCase;

    setUp(() {
      repository = _FakeWordRepository();
      useCase = SaveWordUseCase(repository);
    });

    test('returns ValidationFailure when any field is empty', () async {
      final result = await useCase(word: '', meaning: 'A fruit', translation: 'Manzana');

      expect(result, isA<Left>());
      expect(repository.saveWordCalled, isFalse);
    });

    test('delegates to repository when all fields are valid', () async {
      final result = await useCase(
        word: 'Apple',
        meaning: 'A fruit',
        translation: 'Manzana',
      );

      expect(result, isA<Right>());
      expect(repository.saveWordCalled, isTrue);
    });
  });
}
