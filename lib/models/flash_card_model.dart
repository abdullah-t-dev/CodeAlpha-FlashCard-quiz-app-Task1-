import 'package:cloud_firestore/cloud_firestore.dart';

class Flashcard {
  final String id;
  final String question;
  final String answer;

  Flashcard({required this.answer, required this.id, required this.question});

  factory Flashcard.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Flashcard(
      id: doc.id,
      question: data['question'] ?? '',
      answer: data['answer'] ?? '',
    );
  }
  Map<String, dynamic> toMap() {
    return {'question': question, 'answer': answer};
  }
}
