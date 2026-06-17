import 'package:cloud_firestore/cloud_firestore.dart';
import '../../../../core/error/exceptions.dart';
import '../models/word_model.dart';

abstract class WordFirestoreDataSource {
  /// Adds a new vocabulary document and returns it with its generated id.
  Future<WordModel> addWord(WordModel word);

  /// Real-time stream of the saved vocabulary collection, newest first.
  Stream<List<WordModel>> watchWords();
}

class WordFirestoreDataSourceImpl implements WordFirestoreDataSource {
  final FirebaseFirestore firestore;
  static const String _collection = 'vocabulary';

  WordFirestoreDataSourceImpl({required this.firestore});

  CollectionReference<Map<String, dynamic>> get _ref =>
      firestore.collection(_collection);

  @override
  Future<WordModel> addWord(WordModel word) async {
    try {
      final docRef = await _ref.add(word.toFirestore());
      return WordModel.fromFirestore(docRef.id, word.toFirestore());
    } catch (_) {
      throw const CacheException("Couldn't save word to Firestore.");
    }
  }

  @override
  Stream<List<WordModel>> watchWords() {
    return _ref.orderBy('createdAt', descending: true).snapshots().map(
          (snapshot) => snapshot.docs
              .map((doc) => WordModel.fromFirestore(doc.id, doc.data()))
              .toList(),
        );
  }
}
