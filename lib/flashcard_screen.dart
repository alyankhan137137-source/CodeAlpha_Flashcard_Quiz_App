import 'package:flutter/material.dart';
import 'flashcard_model.dart';

/// The main screen for the Flashcard Quiz App.

/// This screen displays flashcards one at a time and allows the user
/// to navigate through them, toggle answers, and manage the deck.
class FlashcardScreen extends StatefulWidget {
  const FlashcardScreen({super.key});

  @override
  State<FlashcardScreen> createState() => _FlashcardScreenState();
}

class _FlashcardScreenState extends State<FlashcardScreen> {
  /// The list of flashcards currently in the quiz.
  final List<Flashcard> _flashcards = [
    Flashcard(question: 'What is Flutter?', answer: 'An open-source UI toolkit by Google.'),
    Flashcard(question: 'What language does Flutter use?', answer: 'Dart'),
    Flashcard(question: 'What is a Widget?', answer: 'The basic building block of a Flutter UI.'),
    Flashcard(question: 'What is State?', answer: 'Data that can change during the lifetime of the widget.'),
    Flashcard(question: 'What is a Hot Reload?', answer: 'A feature that injects updated source code into the running VM.'),
  ];

  /// The index of the card currently being displayed.
  int _currentIndex = 0;

  /// Whether the answer is currently visible on the card.
  bool _showAnswer = false;

  /// Navigates to the next flashcard in the list.
  void _nextCard() {
    if (_flashcards.isNotEmpty) {
      setState(() {
        _currentIndex = (_currentIndex + 1) % _flashcards.length;
        _showAnswer = false;
      });
    }
  }

  /// Navigates to the previous flashcard in the list.
  void _previousCard() {
    if (_flashcards.isNotEmpty) {
      setState(() {
        _currentIndex = (_currentIndex - 1 + _flashcards.length) % _flashcards.length;
        _showAnswer = false;
      });
    }
  }

  /// Toggles the visibility of the answer on the current card.
  void _toggleAnswer() {
    setState(() {
      _showAnswer = !_showAnswer;
    });
  }

  /// Displays a dialog to either add a new flashcard or edit an existing one.
  /// 
  /// If [card] and [index] are provided, the dialog edits that card.
  /// Otherwise, it creates a new card.
  void _showFlashcardDialog({Flashcard? card, int? index}) {
    final questionController = TextEditingController(text: card?.question ?? '');
    final answerController = TextEditingController(text: card?.answer ?? '');

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(card == null ? 'Add New Card' : 'Edit Card'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: questionController,
                  decoration: const InputDecoration(
                    labelText: 'Question',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 2,
                ),
                const SizedBox(height: 15),
                TextField(
                  controller: answerController,
                  decoration: const InputDecoration(
                    labelText: 'Answer',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 2,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                if (questionController.text.trim().isNotEmpty &&
                    answerController.text.trim().isNotEmpty) {
                  setState(() {
                    if (card == null) {
                      _flashcards.add(Flashcard(
                        question: questionController.text.trim(),
                        answer: answerController.text.trim(),
                      ));
                    } else {
                      _flashcards[index!].question = questionController.text.trim();
                      _flashcards[index].answer = answerController.text.trim();
                    }
                  });
                  Navigator.pop(context);
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green.shade600,
                foregroundColor: Colors.white,
              ),
              child: const Text('Save Card'),
            ),
          ],
        );
      },
    );
  }

  /// Deletes the currently displayed flashcard.
  void _deleteCard() {
    if (_flashcards.isEmpty) return;

    setState(() {
      _flashcards.removeAt(_currentIndex);
      if (_currentIndex >= _flashcards.length && _flashcards.isNotEmpty) {
        _currentIndex = _flashcards.length - 1;
      } else if (_flashcards.isEmpty) {
        _currentIndex = 0;
      }
      _showAnswer = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flashcard Quiz App'),
        centerTitle: true,
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle_outline),
            onPressed: () => _showFlashcardDialog(),
            tooltip: 'Add Flashcard',
          ),
        ],
      ),
      body: _flashcards.isEmpty
          ? _buildEmptyState()
          : _buildQuizContent(),
    );
  }

  /// Builds the UI shown when the flashcard list is empty.
  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.library_books_outlined, size: 80, color: Colors.grey),
          const SizedBox(height: 16),
          const Text(
            'No flashcards yet!',
            style: TextStyle(fontSize: 20, color: Colors.grey),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => _showFlashcardDialog(),
            child: const Text('Create Your First Card'),
          ),
        ],
      ),
    );
  }

  /// Builds the main quiz interface showing the current card and navigation.
  Widget _buildQuizContent() {
    return Container(
      color: Colors.blue.withValues(alpha: 0.03), // Subtle background tint
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 40.0),
      child: Column(
        children: [
          // Larger progress indicator
          Text(
            'Card ${_currentIndex + 1} of ${_flashcards.length}',
            style: TextStyle(
              fontSize: 22, 
              fontWeight: FontWeight.bold,
              color: Colors.blue.shade800,
            ),
          ),
          const SizedBox(height: 40),
          
          Expanded(
            child: GestureDetector(
              onTap: _toggleAnswer,
              child: Card(
                elevation: 10,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20), // Reduced padding to prevent overflow
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: _showAnswer 
                          ? [Colors.green.shade50, Colors.green.shade100] 
                          : [Colors.white, Colors.blue.shade50],
                    ),
                  ),
                  child: Center(
                    child: SingleChildScrollView(
                      // Using SingleChildScrollView prevents the "overflow" error on small screens
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Larger Badge
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                            decoration: BoxDecoration(
                              color: _showAnswer ? Colors.green.shade400 : Colors.blue.shade400,
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Text(
                              _showAnswer ? 'ANSWER' : 'QUESTION',
                              style: const TextStyle(
                                letterSpacing: 2.0,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          const SizedBox(height: 20), // Reduced from 40
                          // Much larger text for readability
                          Text(
                            _showAnswer 
                                ? _flashcards[_currentIndex].answer 
                                : _flashcards[_currentIndex].question,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: _showAnswer ? Colors.green.shade900 : Colors.blue.shade900,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          
          const SizedBox(height: 30),
          Text(
            _showAnswer ? 'Tap to see Question' : 'Tap to see Answer',
            style: TextStyle(
              fontSize: 16,
              color: Colors.blue.shade400, 
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 40),

          // Larger Navigation and Control Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Styled previous button - Larger
              ElevatedButton(
                onPressed: _previousCard,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.blue,
                  side: const BorderSide(color: Colors.blue, width: 2),
                  shape: const CircleBorder(),
                  padding: const EdgeInsets.all(20),
                ),
                child: const Icon(Icons.arrow_back, size: 30),
              ),
              
              // Action buttons group - Styled more prominently
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(40),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 15,
                      offset: const Offset(0, 5),
                    )
                  ],
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.orange, size: 28),
                      onPressed: () => _showFlashcardDialog(
                        card: _flashcards[_currentIndex],
                        index: _currentIndex,
                      ),
                      tooltip: 'Edit',
                    ),
                    const SizedBox(width: 10),
                    IconButton(
                      icon: const Icon(Icons.delete_forever, color: Colors.redAccent, size: 28),
                      onPressed: _deleteCard,
                      tooltip: 'Delete',
                    ),
                  ],
                ),
              ),

              // Styled next button - Larger
              ElevatedButton(
                onPressed: _nextCard,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  shape: const CircleBorder(),
                  padding: const EdgeInsets.all(20),
                ),
                child: const Icon(Icons.arrow_forward, size: 30),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
