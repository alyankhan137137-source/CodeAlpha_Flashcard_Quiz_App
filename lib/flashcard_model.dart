/// A data model representing a single flashcard.
class Flashcard {
  /// The question or prompt on the front of the card.
  String question;

  /// The answer or explanation on the back of the card.
  String answer;

  /// Creates a [Flashcard] with a [question] and an [answer].
  Flashcard({required this.question, required this.answer});
}
