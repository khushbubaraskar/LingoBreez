import 'dart:async';

import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/word_entity.dart';
import '../../domain/repositories/word_repository.dart';
import '../datasources/word_firestore_datasource.dart';
import '../datasources/word_remote_datasource.dart';
import '../models/word_model.dart';

/// Concrete implementation of [WordRepository]. This is the only place in
/// the app that knows both the REST API and Firestore exist — domain and
/// presentation code only ever see [WordRepository].
class WordRepositoryImpl implements WordRepository {
  final WordRemoteDataSource remoteDataSource;
  final WordFirestoreDataSource firestoreDataSource;

  const WordRepositoryImpl({
    required this.remoteDataSource,
    required this.firestoreDataSource,
  });

  @override
  Future<Either<Failure, List<WordEntity>>> getWords() async {
    try {
      final words = await remoteDataSource.getWords();
      return Right(words);
    } on NetworkException catch (e) {
      return Left(NetworkFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, WordEntity>> saveWord({
    required String word,
    required String meaning,
    required String translation,
  }) async {
    try {
      final model = WordModel(
        id: '',
        word: word,
        meaning: meaning,
        translation: translation,
      );
      final saved = await firestoreDataSource.addWord(model);
      return Right(saved);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  @override
  Stream<Either<Failure, List<WordEntity>>> watchSavedWords() {
    // `transform` (rather than `map` + `handleError`) lets us turn stream
    // *errors* into normal *data* events (Left(Failure)), so the UI layer
    // only ever needs to listen for values, never try/catch a stream.
    return firestoreDataSource.watchWords().transform(
      StreamTransformer<List<WordModel>, Either<Failure, List<WordEntity>>>.fromHandlers(
        handleData: (words, sink) => sink.add(Right(words)),
        handleError: (error, stackTrace, sink) =>
            sink.add(Left(CacheFailure(error.toString()))),
      ),
    );
  }
}
