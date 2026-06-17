import 'package:equatable/equatable.dart';

/// The core business object for this feature: a single saved vocabulary
/// word. Lives in the domain layer with zero knowledge of Firestore, JSON,
/// or widgets — that's what makes it "clean".
class WordEntity extends Equatable {
  final String id;
  final String word;
  final String meaning;
  final String translation;

  const WordEntity({
    required this.id,
    required this.word,
    required this.meaning,
    required this.translation,
  });

  @override
  List<Object?> get props => [id, word, meaning, translation];
}
