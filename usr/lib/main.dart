import 'package:flutter/material.dart';

void main() {
  runApp(const ViscosityApp());
}

class ViscosityApp extends StatelessWidget {
  const ViscosityApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Newton\'s Law of Viscosity',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const PresentationScreen(),
      },
    );
  }
}

class SlideData {
  final String title;
  final String content;
  final IconData? icon;
  final String? formula;

  SlideData({
    required this.title,
    required this.content,
    this.icon,
    this.formula,
  });
}

class QuestionData {
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  QuestionData({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });
}

class PresentationScreen extends StatefulWidget {
  const PresentationScreen({super.key});

  @override
  State<PresentationScreen> createState() => _PresentationScreenState();
}

class _PresentationScreenState extends State<PresentationScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  final List<SlideData> slides = [
    SlideData(
      title: 'Introduction to Viscosity',
      content:
          'Viscosity is a measure of a fluid\'s resistance to gradual deformation by shear stress or tensile stress. For liquids, it corresponds to the informal concept of "thickness".',
      icon: Icons.water_drop,
    ),
    SlideData(
      title: 'Newton\'s Law of Viscosity',
      content:
          'Newton\'s law of viscosity states that the shear stress between adjacent fluid layers is proportional to the negative value of the velocity gradient between the two layers.',
      formula: 'τ = μ (du/dy)',
      icon: Icons.functions,
    ),
    SlideData(
      title: 'Variables Explained',
      content:
          '• τ (Tau) = Shear Stress\n• μ (Mu) = Dynamic Viscosity\n• du/dy = Velocity Gradient (Rate of Shear Strain)',
      icon: Icons.info_outline,
    ),
    SlideData(
      title: 'Newtonian vs. Non-Newtonian',
      content:
          'Fluids that obey Newton\'s law of viscosity are called Newtonian fluids (e.g., water, air). Those that do not are Non-Newtonian fluids (e.g., ketchup, blood, cornstarch in water).',
      icon: Icons.science,
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentIndex < slides.length) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _prevPage() {
    if (_currentIndex > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Newton\'s Law of Viscosity'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: PageView.builder(
        controller: _pageController,
        onPageChanged: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        itemCount: slides.length + 1, // +1 for Quiz
        itemBuilder: (context, index) {
          if (index == slides.length) {
            return const QuizScreen();
          }
          final slide = slides[index];
          return Padding(
            padding: const EdgeInsets.all(32.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (slide.icon != null)
                  Icon(
                    slide.icon,
                    size: 100,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                const SizedBox(height: 32),
                Text(
                  slide.title,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                if (slide.formula != null)
                  Container(
                    padding: const EdgeInsets.all(16),
                    margin: const EdgeInsets.only(bottom: 24),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surfaceVariant,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      slide.formula!,
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontFamily: 'monospace',
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                Text(
                  slide.content,
                  style: Theme.of(context).textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton.icon(
                onPressed: _currentIndex > 0 ? _prevPage : null,
                icon: const Icon(Icons.arrow_back),
                label: const Text('Previous'),
              ),
              Text(
                '${_currentIndex + 1} / ${slides.length + 1}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              if (_currentIndex < slides.length)
                TextButton.icon(
                  onPressed: _nextPage,
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text('Next'),
                  style: TextButton.styleFrom(
                    iconColor: Theme.of(context).colorScheme.primary,
                  ),
                )
              else
                const TextButton(
                  onPressed: null,
                  child: Text('End of Presentation'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final List<QuestionData> questions = [
    QuestionData(
      question: 'What does Newton\'s Law of Viscosity relate?',
      options: [
        'Pressure and Volume',
        'Shear Stress and Velocity Gradient',
        'Temperature and Density',
        'Force and Mass'
      ],
      correctIndex: 1,
      explanation: 'Newton\'s Law of Viscosity states that shear stress is proportional to the velocity gradient.',
    ),
    QuestionData(
      question: 'Which of the following is a Newtonian fluid?',
      options: ['Ketchup', 'Blood', 'Water', 'Cornstarch mixture'],
      correctIndex: 2,
      explanation: 'Water has a constant viscosity regardless of shear stress, making it a Newtonian fluid.',
    ),
    QuestionData(
      question: 'In the formula τ = μ (du/dy), what does μ represent?',
      options: ['Kinematic Viscosity', 'Shear Stress', 'Velocity Gradient', 'Dynamic Viscosity'],
      correctIndex: 3,
      explanation: 'μ (mu) represents dynamic viscosity, the constant of proportionality in Newton\'s law.',
    ),
  ];

  int _currentQuestionIndex = 0;
  int? _selectedAnswerIndex;
  bool _isAnswered = false;
  int _score = 0;

  void _submitAnswer(int index) {
    if (_isAnswered) return;
    setState(() {
      _selectedAnswerIndex = index;
      _isAnswered = true;
      if (index == questions[_currentQuestionIndex].correctIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    setState(() {
      if (_currentQuestionIndex < questions.length - 1) {
        _currentQuestionIndex++;
        _selectedAnswerIndex = null;
        _isAnswered = false;
      } else {
        _showResults();
      }
    });
  }

  void _showResults() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: const Text('Quiz Completed!'),
        content: Text('You scored $_score out of ${questions.length}.'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              setState(() {
                _currentQuestionIndex = 0;
                _selectedAnswerIndex = null;
                _isAnswered = false;
                _score = 0;
              });
            },
            child: const Text('Restart Quiz'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final question = questions[_currentQuestionIndex];
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Self-Study Assessment',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24),
          Text(
            'Question ${_currentQuestionIndex + 1} of ${questions.length}',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 16),
          Text(
            question.question,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 24),
          ...List.generate(
            question.options.length,
            (index) {
              final isSelected = _selectedAnswerIndex == index;
              final isCorrect = index == question.correctIndex;
              
              Color buttonColor = Theme.of(context).colorScheme.surfaceVariant;
              if (_isAnswered) {
                if (isCorrect) {
                  buttonColor = Colors.green.shade300;
                } else if (isSelected) {
                  buttonColor = Colors.red.shade300;
                }
              }

              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: buttonColor,
                    padding: const EdgeInsets.all(16),
                    alignment: Alignment.centerLeft,
                  ),
                  onPressed: () => _submitAnswer(index),
                  child: Text(
                    question.options[index],
                    style: TextStyle(
                      color: _isAnswered && (isCorrect || isSelected) ? Colors.black87 : null,
                    ),
                  ),
                ),
              );
            },
          ),
          if (_isAnswered) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                question.explanation,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                ),
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _nextQuestion,
              child: Text(_currentQuestionIndex < questions.length - 1 ? 'Next Question' : 'Finish Quiz'),
            ),
          ],
        ],
      ),
    );
  }
}
