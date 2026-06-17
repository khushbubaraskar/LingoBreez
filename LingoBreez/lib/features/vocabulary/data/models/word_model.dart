import '../../domain/entities/word_entity.dart';

/// Data-layer model. Extends [WordEntity] so it can be passed straight to
/// the domain/presentation layers, while owning all serialization logic
/// here where it belongs.
class WordModel extends WordEntity {
  const WordModel({
    required super.id,
    required super.word,
    required super.meaning,
    required super.translation,
  });

  /// Parses a single item from the Node `GET /words` JSON response.
  factory WordModel.fromJson(Map<String, dynamic> json) {
    return WordModel(
      id: json['id']?.toString() ?? '',
      word: json['word'] as String? ?? '',
      meaning: json['meaning'] as String? ?? '',
      translation: json['translation'] as String? ?? '',
    );
  }

  /// Parses a Firestore document snapshot's data map.
  factory WordModel.fromFirestore(String id, Map<String, dynamic> data) {
    return WordModel(
      id: id,
      word: data['word'] as String? ?? '',
      meaning: data['meaning'] as String? ?? '',
      translation: data['translation'] as String? ?? '',
    );
  }

  /// Shape written to Firestore. `id` is excluded — Firestore assigns the
  /// document ID, which already serves that purpose.
  Map<String, dynamic> toFirestore() {
    return {
      'word': word,
      'meaning': meaning,
      'translation': translation,
      'createdAt': DateTime.now().toIso8601String(),
    };
  }
}
