import 'package:flutter/material.dart';
import 'package:task1/models/flash_card_model.dart';
import 'package:task1/services/flashcard_service.dart';

class AddEditScreen extends StatefulWidget {
  final Flashcard? card;
  const AddEditScreen({super.key, this.card});

  @override
  State<AddEditScreen> createState() => _AddEditScreenState();
}

class _AddEditScreenState extends State<AddEditScreen> {
  final _questionController = TextEditingController();
  final _answerController = TextEditingController();
  final _service = FlashcardService();
  bool get _isEditing => widget.card != null;

  @override
  void initState() {
    super.initState();
    if (_isEditing) {
      _questionController.text = widget.card!.question;
      _answerController.text = widget.card!.answer;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(_isEditing ? 'Edit Flashcard' : 'Add Flashcard'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _questionController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: 'Question',

                filled: true,
                fillColor: Colors.black,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _answerController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: 'Answer',
                filled: true,
                fillColor: Colors.black,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                final question = _questionController.text.trim();
                final answer = _answerController.text.trim();

                if (question.isEmpty || answer.isEmpty) return;

                if (_isEditing) {
                  _service.updateFlashcard(widget.card!.id, question, answer);
                } else {
                  _service.addFlashcard(question, answer);
                }

                Navigator.pop(context);
              },
              child: Text(_isEditing ? 'Save Changes' : 'Add Flashcard'),
            ),
          ],
        ),
      ),
    );
  }
}
