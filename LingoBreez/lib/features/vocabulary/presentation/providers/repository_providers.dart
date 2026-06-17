import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

import '../../data/datasources/word_firestore_datasource.dart';
import '../../data/datasources/word_remote_datasource.dart';
import '../../data/repositories/word_repository_impl.dart';
import '../../domain/repositories/word_repository.dart';
import '../../domain/usecases/get_words_usecase.dart';
import '../../domain/usecases/save_word_usecase.dart';
import '../../domain/usecases/watch_saved_words_usecase.dart';

/// This file is the feature's dependency-injection graph. Every provider
/// below simply wires one layer to the next — no business logic lives
/// here, which keeps Clean Architecture's layers honest and swappable
/// (e.g. swapping in a fake repository for widget tests is one override).
final httpClientProvider = Provider<http.Client>((ref) => http.Client());

final firestoreProvider = Provider<FirebaseFirestore>(
  (ref) => FirebaseFirestore.instance,
);

final wordRemoteDataSourceProvider = Provider<WordRemoteDataSource>(
  (ref) => WordRemoteDataSourceImpl(client: ref.watch(httpClientProvider)),
);

final wordFirestoreDataSourceProvider = Provider<WordFirestoreDataSource>(
  (ref) =>
      WordFirestoreDataSourceImpl(firestore: ref.watch(firestoreProvider)),
);

final wordRepositoryProvider = Provider<WordRepository>(
  (ref) => WordRepositoryImpl(
    remoteDataSource: ref.watch(wordRemoteDataSourceProvider),
    firestoreDataSource: ref.watch(wordFirestoreDataSourceProvider),
  ),
);

final getWordsUseCaseProvider = Provider<GetWordsUseCase>(
  (ref) => GetWordsUseCase(ref.watch(wordRepositoryProvider)),
);

final saveWordUseCaseProvider = Provider<SaveWordUseCase>(
  (ref) => SaveWordUseCase(ref.watch(wordRepositoryProvider)),
);

final watchSavedWordsUseCaseProvider = Provider<WatchSavedWordsUseCase>(
  (ref) => WatchSavedWordsUseCase(ref.watch(wordRepositoryProvider)),
);
