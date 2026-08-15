import 'package:flutter/material.dart';
import 'package:task1/models/flash_card_model.dart';
import 'package:task1/screens/study_screen.dart';
import 'package:task1/services/flashcard_service.dart';
import 'package:task1/screens/add_edit_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final service = FlashcardService();

    return StreamBuilder<List<Flashcard>>(
      stream: service.getFlashcards(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final cards = snapshot.data!;

        return Scaffold(
          appBar: AppBar(
            title: const Text(
              'My Flashcards',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            centerTitle: true,
          ),
          body: cards.isEmpty
              ? const Center(
                  child: Text('No flashcards yet. Tap + to add one.'),
                )
              : ListView.builder(
                  itemCount: cards.length,
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 90),
                  itemBuilder: (context, index) {
                    final card = cards[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      elevation: 0,
                      color: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                        side: BorderSide(color: Colors.grey.shade200),
                      ),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        title: Text(
                          card.question,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            card.answer,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => AddEditScreen(card: card),
                            ),
                          );
                        },
                        trailing: IconButton(
                          icon: Icon(
                            Icons.delete_outline,
                            color: Colors.red.shade300,
                          ),
                          onPressed: () {
                            service.deleteFlashcard(card.id);
                          },
                        ),
                      ),
                    );
                  },
                ),
          floatingActionButton: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              FloatingActionButton(
                backgroundColor: Colors.black,
                heroTag: 'study',
                foregroundColor: Colors.white,
                onPressed: () {
                  if (cards.isEmpty) return;
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => StudyScreen(cards: cards),
                    ),
                  );
                },
                child: const Icon(Icons.school),
              ),
              const SizedBox(height: 12),
              FloatingActionButton(
                backgroundColor: Colors.black,
                heroTag: 'add',
                foregroundColor: Colors.white,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AddEditScreen()),
                  );
                },
                child: const Icon(Icons.add),
              ),
            ],
          ),
        );
      },
    );
  }
}
