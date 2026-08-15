import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:task1/models/flash_card_model.dart';

class FlashcardService {
  final CollectionReference _collection = FirebaseFirestore.instance.collection(
    'flashcards',
  );

  Stream<List<Flashcard>> getFlashcards() {
    return _collection.snapshots().map(
      (snapshot) => snapshot.docs.map((doc) => Flashcard.fromDoc(doc)).toList(),
    );
  }

  Future<void> addFlashcard(String question, String answer) {
    return _collection.add({'question': question, 'answer': answer});
  }

  Future<void> updateFlashcard(String id, String question, String answer) {
    return _collection.doc(id).update({'question': question, 'answer': answer});
  }

  Future<void> deleteFlashcard(String id) {
    return _collection.doc(id).delete();
  }
}
