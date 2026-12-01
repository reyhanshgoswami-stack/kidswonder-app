import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

void main() {
  runApp(const KidsWonderApp());
}

// ==========================================
// 0. GLOBAL VOICE HELPER (Real Speech Engine)
// ==========================================
class VoiceNarrator {
  static final FlutterTts _tts = FlutterTts();
  static bool _isInitialized = false;

  static Future<void> speak(String text) async {
    if (!_isInitialized) {
      await _tts.setLanguage('en-US');
      await _tts.setPitch(1.25); // Cheerful, higher pitch for kids
      await _tts.setSpeechRate(0.45); // Clear, slightly slower pace
      _isInitialized = true;
    }
    await _tts.stop();
    await _tts.speak(text);
  }
}

class KidsWonderApp extends StatelessWidget {
  const KidsWonderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KidsWonder Play & Learn',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color(0xFFFF3366),
        scaffoldBackgroundColor: const Color(0xFFFFF6E5),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          titleTextStyle: TextStyle(
            color: Color(0xFF1E1E2C),
            fontSize: 26,
            fontWeight: FontWeight.w900,
            letterSpacing: 0.6,
          ),
          iconTheme: IconThemeData(color: Color(0xFF1E1E2C)),
        ),
      ),
      home: const HomeDashboardScreen(),
    );
  }
}

// ==========================================
// 1. DATA MODELS & VIBRANT CONTENT
// ==========================================
class LearningItem {
  final String title;
  final String subtitle;
  final String voiceLine;
  final String phonicsHint;
  final String imageUrl;
  final List<Color> gradientColors;

  const LearningItem({
    required this.title,
    required this.subtitle,
    required this.voiceLine,
    required this.phonicsHint,
    required this.imageUrl,
    required this.gradientColors,
  });
}

class QuizQuestion {
  final String question;
  final String imageUrl;
  final List<String> options;
  final int correctIndex;

  const QuizQuestion({
    required this.question,
    required this.imageUrl,
    required this.options,
    required this.correctIndex,
  });
}

class LearningRepository {
  static const List<LearningItem> alphabets = [
    LearningItem(
      title: 'A',
      subtitle: 'A is for Apple',
      voiceLine: 'A! A is for Apple! A sweet red apple.',
      phonicsHint: 'Phonics: /æ/ as in Apple',
      imageUrl:
          'https://images.unsplash.com/photo-1560806887-1e4cd0b6cbd6?w=600',
      gradientColors: [Color(0xFFFF2A5F), Color(0xFFFF758F)],
    ),
    LearningItem(
      title: 'B',
      subtitle: 'B is for Ball',
      voiceLine: 'B! B is for Ball! Bounce the colorful ball.',
      phonicsHint: 'Phonics: /b/ as in Ball',
      imageUrl:
          'https://images.unsplash.com/photo-1519861531473-9200262188bf?w=600',
      gradientColors: [Color(0xFF00B4D8), Color(0xFF48CAE4)],
    ),
    LearningItem(
      title: 'C',
      subtitle: 'C is for Cat',
      voiceLine: 'C! C is for Cat! Meow says the cute cat.',
      phonicsHint: 'Phonics: /k/ as in Cat',
      imageUrl:
          'https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?w=600',
      gradientColors: [Color(0xFFFF9E00), Color(0xFFFFD000)],
    ),
    LearningItem(
      title: 'D',
      subtitle: 'D is for Dog',
      voiceLine: 'D! D is for Dog! Woof woof says the happy dog.',
      phonicsHint: 'Phonics: /d/ as in Dog',
      imageUrl:
          'https://images.unsplash.com/photo-1543466835-00a7907e9de1?w=600',
      gradientColors: [Color(0xFF7209B7), Color(0xFFB5179E)],
    ),
    LearningItem(
      title: 'E',
      subtitle: 'E is for Elephant',
      voiceLine: 'E! E is for Elephant! A giant friendly elephant.',
      phonicsHint: 'Phonics: /ɛ/ as in Elephant',
      imageUrl:
          'https://images.unsplash.com/photo-1557050543-4d5f4e07ef46?w=600',
      gradientColors: [Color(0xFF3A86FF), Color(0xFF00F5D4)],
    ),
    LearningItem(
      title: 'F',
      subtitle: 'F is for Fish',
      voiceLine: 'F! F is for Fish! Swimming in the blue ocean.',
      phonicsHint: 'Phonics: /f/ as in Fish',
      imageUrl:
          'https://images.unsplash.com/photo-1524704654690-b56c05c78a00?w=600',
      gradientColors: [Color(0xFFFF5400), Color(0xFFFFBD00)],
    ),
  ];

  static const List<LearningItem> numbers = [
    LearningItem(
      title: '1',
      subtitle: 'One Bright Sun',
      voiceLine: 'Number One! One bright shining sun.',
      phonicsHint: 'Count: 1 Sun',
      imageUrl:
          'https://images.unsplash.com/photo-1532693322450-2cb5c511067d?w=600',
      gradientColors: [Color(0xFFFF9E00), Color(0xFFFFDD00)],
    ),
    LearningItem(
      title: '2',
      subtitle: 'Two Flying Birds',
      voiceLine: 'Number Two! One, two flying birds.',
      phonicsHint: 'Count: 1, 2 Birds',
      imageUrl:
          'https://images.unsplash.com/photo-1444464666168-49d633b86797?w=600',
      gradientColors: [Color(0xFF00BBF9), Color(0xFF00F5D4)],
    ),
    LearningItem(
      title: '3',
      subtitle: 'Three Cupcakes',
      voiceLine: 'Number Three! One, two, three yummy cupcakes.',
      phonicsHint: 'Count: 1, 2, 3 Cupcakes',
      imageUrl:
          'https://images.unsplash.com/photo-1576618148400-f54bed99fcfd?w=600',
      gradientColors: [Color(0xFFF15BB5), Color(0xFFFF758F)],
    ),
    LearningItem(
      title: '4',
      subtitle: 'Four Pretty Flowers',
      voiceLine: 'Number Four! One, two, three, four colorful flowers.',
      phonicsHint: 'Count: 1, 2, 3, 4 Flowers',
      imageUrl:
          'https://images.unsplash.com/photo-1490750967868-88aa4486c946?w=600',
      gradientColors: [Color(0xFF9B5DE5), Color(0xFFF15BB5)],
    ),
    LearningItem(
      title: '5',
      subtitle: 'Five Shining Stars',
      voiceLine: 'Number Five! One, two, three, four, five twinkling stars.',
      phonicsHint: 'Count: 1, 2, 3, 4, 5 Stars',
      imageUrl:
          'https://images.unsplash.com/photo-1519681393784-d120267933ba?w=600',
      gradientColors: [Color(0xFF4361EE), Color(0xFF4CC9F0)],
    ),
  ];

  static const List<LearningItem> animals = [
    LearningItem(
      title: 'Lion',
      subtitle: 'King of the Jungle',
      voiceLine: 'This is a Lion! Roar! The Lion is the king of the jungle.',
      phonicsHint: 'Sound: Roar!',
      imageUrl:
          'https://images.unsplash.com/photo-1546182990-dffeafbe841d?w=600',
      gradientColors: [Color(0xFFFF8500), Color(0xFFFFC300)],
    ),
    LearningItem(
      title: 'Panda',
      subtitle: 'Cute Bamboo Lover',
      voiceLine: 'This is a Panda! Pandas love eating green bamboo.',
      phonicsHint: 'Habitat: Bamboo Forests',
      imageUrl:
          'https://images.unsplash.com/photo-1564349683136-77e08dba1ef7?w=600',
      gradientColors: [Color(0xFF06D6A0), Color(0xFF118AB2)],
    ),
    LearningItem(
      title: 'Giraffe',
      subtitle: 'Tallest Animal',
      voiceLine: 'This is a Giraffe! Giraffes have super long necks.',
      phonicsHint: 'Fact: Tallest land animal',
      imageUrl:
          'https://images.unsplash.com/photo-1547721064-da6cfb341d50?w=600',
      gradientColors: [Color(0xFFFFB703), Color(0xFFFB8500)],
    ),
    LearningItem(
      title: 'Penguin',
      subtitle: 'Happy Ice Swimmer',
      voiceLine: 'This is a Penguin! Penguins love swimming in icy water.',
      phonicsHint: 'Fact: Super fast swimmer',
      imageUrl:
          'https://images.unsplash.com/photo-1551986782-d0169b3f8fa7?w=600',
      gradientColors: [Color(0xFF3A86FF), Color(0xFF8338EC)],
    ),
  ];

  static const List<LearningItem> fruits = [
    LearningItem(
      title: 'Strawberry',
      subtitle: 'Sweet Red Berry',
      voiceLine: 'Strawberry! A sweet and juicy red strawberry.',
      phonicsHint: 'Healthy & full of Vitamin C',
      imageUrl:
          'https://images.unsplash.com/photo-1464965911861-746a04b4bca6?w=600',
      gradientColors: [Color(0xFFFF0A54), Color(0xFFFF7096)],
    ),
    LearningItem(
      title: 'Banana',
      subtitle: 'Yummy Yellow Fruit',
      voiceLine: 'Banana! A sweet yellow banana that gives energy.',
      phonicsHint: 'Monkeys favorite fruit',
      imageUrl:
          'https://images.unsplash.com/photo-1571771894821-ce9b6c11b08e?w=600',
      gradientColors: [Color(0xFFFFC300), Color(0xFFFFE169)],
    ),
    LearningItem(
      title: 'Orange',
      subtitle: 'Juicy Citrus Fruit',
      voiceLine: 'Orange! A round and juicy orange.',
      phonicsHint: 'Sweet and tangy flavor',
      imageUrl:
          'https://images.unsplash.com/photo-1547514701-42782101795e?w=600',
      gradientColors: [Color(0xFFFF5400), Color(0xFFFF9E00)],
    ),
    LearningItem(
      title: 'Watermelon',
      subtitle: 'Cool Summer Fruit',
      voiceLine: 'Watermelon! Green outside and sweet red inside.',
      phonicsHint: 'Super refreshing in summer',
      imageUrl:
          'https://images.unsplash.com/photo-1587049352846-4a222e784d38?w=600',
      gradientColors: [Color(0xFF00B4D8), Color(0xFF06D6A0)],
    ),
  ];

  static const List<QuizQuestion> quizQuestions = [
    QuizQuestion(
      question: 'Which animal is known as the King of the Jungle?',
      imageUrl:
          'https://images.unsplash.com/photo-1546182990-dffeafbe841d?w=600',
      options: ['Elephant', 'Lion', 'Penguin', 'Cat'],
      correctIndex: 1,
    ),
    QuizQuestion(
      question: 'Which letter does "Apple" start with?',
      imageUrl:
          'https://images.unsplash.com/photo-1560806887-1e4cd0b6cbd6?w=600',
      options: ['B', 'C', 'A', 'D'],
      correctIndex: 2,
    ),
    QuizQuestion(
      question: 'What color is a ripe Banana?',
      imageUrl:
          'https://images.unsplash.com/photo-1571771894821-ce9b6c11b08e?w=600',
      options: ['Blue', 'Purple', 'Yellow', 'Black'],
      correctIndex: 2,
    ),
    QuizQuestion(
      question: 'Which animal loves eating bamboo?',
      imageUrl:
          'https://images.unsplash.com/photo-1564349683136-77e08dba1ef7?w=600',
      options: ['Panda', 'Dog', 'Fish', 'Giraffe'],
      correctIndex: 0,
    ),
  ];
}

// ==========================================
// 2. HOME DASHBOARD SCREEN (Vibrant & Playful)
// ==========================================
class HomeDashboardScreen extends StatefulWidget {
  const HomeDashboardScreen({super.key});

  @override
  State<HomeDashboardScreen> createState() => _HomeDashboardScreenState();
}

class _HomeDashboardScreenState extends State<HomeDashboardScreen> {
  int _earnedStars = 5;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 500), () {
      VoiceNarrator.speak(
        'Welcome to Kids Wonder! Tap any colorful card to start learning!',
      );
    });
  }

  void _addStars(int count) {
    setState(() {
      _earnedStars += count;
    });
  }

  void _openParentGate() {
    VoiceNarrator.speak('Parent Zone. Please solve the math question.');
    final TextEditingController answerController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        title: const Row(
          children: [
            Icon(Icons.lock_rounded, color: Color(0xFF7209B7)),
            SizedBox(width: 8),
            Text('Parent Zone', style: TextStyle(fontWeight: FontWeight.w900)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Solve to verify you are a parent:\nWhat is 14 + 9 ?'),
            const SizedBox(height: 12),
            TextField(
              controller: answerController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: 'Enter answer',
                filled: true,
                fillColor: Colors.purple.shade50,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF7209B7),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            onPressed: () {
              if (answerController.text.trim() == '23') {
                Navigator.pop(context);
                _showParentReportModal();
              } else {
                VoiceNarrator.speak('Oops! Try again.');
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Incorrect answer! Try again.')),
                );
              }
            },
            child: const Text('Unlock'),
          ),
        ],
      ),
    );
  }

  void _showParentReportModal() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Child Learning Progress',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const CircleAvatar(
                backgroundColor: Color(0xFFFFB703),
                child: Icon(Icons.star_rounded, color: Colors.white),
              ),
              title: const Text('Total Stars Earned'),
              trailing: Text(
                '$_earnedStars Stars',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
            ListTile(
              leading: const CircleAvatar(
                backgroundColor: Color(0xFF06D6A0),
                child: Icon(Icons.volume_up_rounded, color: Colors.white),
              ),
              title: const Text('Voice Narration'),
              trailing: const Text(
                'Active (English)',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF2A5F),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                onPressed: () {
                  setState(() => _earnedStars = 0);
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.refresh_rounded),
                label: const Text('Reset Star Rewards'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final modules = [
      {
        'title': 'Alphabets',
        'subtitle': 'A to Z with Voice',
        'icon': Icons.abc_rounded,
        'colors': [const Color(0xFFFF2A5F), const Color(0xFFFF758F)],
        'voice': 'Alphabets! Let us learn A to Z!',
        'screen': FlashcardLearningScreen(
          categoryTitle: 'Alphabets',
          items: LearningRepository.alphabets,
          onStarEarned: () => _addStars(1),
        ),
      },
      {
        'title': 'Numbers',
        'subtitle': '1 to 5 Counting',
        'icon': Icons.onetwothree_rounded,
        'colors': [const Color(0xFF00B4D8), const Color(0xFF48CAE4)],
        'voice': 'Numbers! Let us count together!',
        'screen': FlashcardLearningScreen(
          categoryTitle: 'Numbers',
          items: LearningRepository.numbers,
          onStarEarned: () => _addStars(1),
        ),
      },
      {
        'title': 'Animals',
        'subtitle': 'Jungle Friends',
        'icon': Icons.pets_rounded,
        'colors': [const Color(0xFFFF8500), const Color(0xFFFFC300)],
        'voice': 'Animals! Meet our cute animal friends!',
        'screen': FlashcardLearningScreen(
          categoryTitle: 'Animals',
          items: LearningRepository.animals,
          onStarEarned: () => _addStars(1),
        ),
      },
      {
        'title': 'Fruits',
        'subtitle': 'Sweet & Healthy',
        'icon': Icons.apple_rounded,
        'colors': [const Color(0xFF06D6A0), const Color(0xFF118AB2)],
        'voice': 'Fruits! Yummy and healthy fruits!',
        'screen': FlashcardLearningScreen(
          categoryTitle: 'Fruits',
          items: LearningRepository.fruits,
          onStarEarned: () => _addStars(1),
        ),
      },
      {
        'title': 'Magic Slate',
        'subtitle': 'Draw & Paint',
        'icon': Icons.brush_rounded,
        'colors': [const Color(0xFF7209B7), const Color(0xFFB5179E)],
        'voice': 'Magic Slate! Pick a bright color and start drawing!',
        'screen': DrawingCanvasScreen(onSaveArt: () => _addStars(3)),
      },
      {
        'title': 'Fun Quiz',
        'subtitle': 'Play & Win Stars',
        'icon': Icons.quiz_rounded,
        'colors': [const Color(0xFF3A86FF), const Color(0xFF00BBF9)],
        'voice': 'Fun Quiz Time! Answer the questions to win shiny stars!',
        'screen': QuizChallengeScreen(
          onQuizComplete: (stars) => _addStars(stars),
        ),
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('KidsWonder'),
        leading: IconButton(
          tooltip: 'Parent Zone',
          onPressed: _openParentGate,
          icon: const Icon(Icons.admin_panel_settings_rounded, size: 30),
        ),
        actions: [
          GestureDetector(
            onTap: () => VoiceNarrator.speak(
              'You have $_earnedStars shiny stars! Keep learning!',
            ),
            child: Container(
              margin: const EdgeInsets.only(right: 16),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFF9E00), Color(0xFFFFD000)],
                ),
                borderRadius: BorderRadius.circular(22),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFF9E00).withOpacity(0.45),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  const Icon(Icons.star_rounded, color: Colors.white, size: 24),
                  const SizedBox(width: 4),
                  Text(
                    '$_earnedStars',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 17,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Vibrant Hero Banner with Tap-to-Speak
            GestureDetector(
              onTap: () => VoiceNarrator.speak(
                'Hello Little Explorer! Tap any card below to learn and play!',
              ),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF7209B7),
                      Color(0xFFF72585),
                      Color(0xFFFF9E00),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFF72585).withOpacity(0.4),
                      blurRadius: 18,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hello, Little Explorer!',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 23,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'Tap any card to hear its voice and collect shiny stars!',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.25),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: const Icon(
                        Icons.volume_up_rounded,
                        color: Colors.white,
                        size: 38,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),
            const Text(
              'Pick a Fun Activity',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.w900,
                color: Color(0xFF1E1E2C),
              ),
            ),
            const SizedBox(height: 14),

            // Vibrant Category Grid
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: modules.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.92,
              ),
              itemBuilder: (context, index) {
                final item = modules[index];
                final colors = item['colors'] as List<Color>;
                return BouncyCategoryCard(
                  title: item['title'] as String,
                  subtitle: item['subtitle'] as String,
                  icon: item['icon'] as IconData,
                  gradientColors: colors,
                  onTap: () {
                    VoiceNarrator.speak(item['voice'] as String);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => item['screen'] as Widget,
                      ),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class BouncyCategoryCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final List<Color> gradientColors;
  final VoidCallback onTap;

  const BouncyCategoryCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.gradientColors,
    required this.onTap,
  });

  @override
  State<BouncyCategoryCard> createState() => _BouncyCategoryCardState();
}

class _BouncyCategoryCardState extends State<BouncyCategoryCard> {
  double _scale = 1.0;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _scale = 0.92),
      onTapUp: (_) {
        setState(() => _scale = 1.0);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _scale = 1.0),
      child: AnimatedScale(
        scale: _scale,
        duration: const Duration(milliseconds: 120),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: widget.gradientColors,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: widget.gradientColors.first.withOpacity(0.4),
                blurRadius: 14,
                offset: const Offset(0, 7),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.28),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white.withOpacity(0.6),
                    width: 2,
                  ),
                ),
                child: Icon(widget.icon, color: Colors.white, size: 42),
              ),
              const SizedBox(height: 14),
              Text(
                widget.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 21,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                widget.subtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==========================================
// 3. INTERACTIVE TALKING FLASHCARDS
// ==========================================
class FlashcardLearningScreen extends StatefulWidget {
  final String categoryTitle;
  final List<LearningItem> items;
  final VoidCallback onStarEarned;

  const FlashcardLearningScreen({
    super.key,
    required this.categoryTitle,
    required this.items,
    required this.onStarEarned,
  });

  @override
  State<FlashcardLearningScreen> createState() =>
      _FlashcardLearningScreenState();
}

class _FlashcardLearningScreenState extends State<FlashcardLearningScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;
  bool _isSpeakingAnimation = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 400), () {
      if (mounted) VoiceNarrator.speak(widget.items[0].voiceLine);
    });
  }

  void _speakItem(LearningItem item, {bool awardStar = true}) {
    setState(() => _isSpeakingAnimation = true);
    VoiceNarrator.speak(item.voiceLine);

    if (awardStar) {
      widget.onStarEarned();
      ScaffoldMessenger.of(context).clearSnackBars();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: item.gradientColors.first,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          duration: const Duration(seconds: 2),
          content: Row(
            children: [
              const Icon(
                Icons.star_rounded,
                color: Colors.yellowAccent,
                size: 28,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  '${item.subtitle} (+1 Star!)',
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) setState(() => _isSpeakingAnimation = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final currentItem = widget.items[_currentIndex];
    final primaryColor = currentItem.gradientColors.first;

    return Scaffold(
      appBar: AppBar(title: Text(widget.categoryTitle)),
      body: Column(
        children: [
          // Glowing Progress Dots
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                widget.items.length,
                (idx) => AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  height: 12,
                  width: _currentIndex == idx ? 32 : 12,
                  decoration: BoxDecoration(
                    color: _currentIndex == idx
                        ? primaryColor
                        : Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ),

          // Swipeable Talking Flashcards
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: widget.items.length,
              onPageChanged: (index) {
                setState(() => _currentIndex = index);
                VoiceNarrator.speak(widget.items[index].voiceLine);
              },
              itemBuilder: (context, index) {
                final item = widget.items[index];
                final cardColor = item.gradientColors.first;
                return Padding(
                  padding: const EdgeInsets.all(20),
                  child: GestureDetector(
                    onTap: () => _speakItem(item),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(34),
                        border: Border.all(color: cardColor, width: 5),
                        boxShadow: [
                          BoxShadow(
                            color: cardColor.withOpacity(0.28),
                            blurRadius: 22,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          // Vibrant Gradient Header
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: item.gradientColors,
                              ),
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(28),
                              ),
                            ),
                            child: Text(
                              item.title,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 52,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),

                          // Photo with Tap-to-Hear
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(24),
                                child: Image.network(
                                  item.imageUrl,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                  loadingBuilder: (context, child, progress) {
                                    if (progress == null) return child;
                                    return Center(
                                      child: CircularProgressIndicator(
                                        color: cardColor,
                                      ),
                                    );
                                  },
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      color: cardColor.withOpacity(0.15),
                                      child: Center(
                                        child: Icon(
                                          Icons.image_rounded,
                                          size: 80,
                                          color: cardColor,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                          ),

                          // Title & Phonics
                          Text(
                            item.subtitle,
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.w900,
                              color: cardColor,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            item.phonicsHint,
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey.shade700,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Big Speak Button
                          Padding(
                            padding: const EdgeInsets.only(bottom: 20),
                            child: AnimatedScale(
                              scale: _isSpeakingAnimation ? 1.15 : 1.0,
                              duration: const Duration(milliseconds: 200),
                              child: ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: cardColor,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 30,
                                    vertical: 15,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(26),
                                  ),
                                ),
                                onPressed: () => _speakItem(item),
                                icon: const Icon(
                                  Icons.volume_up_rounded,
                                  size: 30,
                                ),
                                label: const Text(
                                  'Tap to Hear Voice',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // Prev / Next Controls
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF1E1E2C),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 22,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: _currentIndex > 0
                      ? () => _pageController.previousPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        )
                      : null,
                  icon: const Icon(Icons.arrow_back_rounded),
                  label: const Text(
                    'Prev',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 26,
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: _currentIndex < widget.items.length - 1
                      ? () => _pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        )
                      : null,
                  icon: const Icon(Icons.arrow_forward_rounded),
                  label: const Text(
                    'Next',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// 4. TALKING MAGIC DRAWING SLATE
// ==========================================
class DrawingStroke {
  final List<Offset> points;
  final Color color;
  final double strokeWidth;

  DrawingStroke({
    required this.points,
    required this.color,
    required this.strokeWidth,
  });
}

class DrawingCanvasScreen extends StatefulWidget {
  final VoidCallback onSaveArt;

  const DrawingCanvasScreen({super.key, required this.onSaveArt});

  @override
  State<DrawingCanvasScreen> createState() => _DrawingCanvasScreenState();
}

class _DrawingCanvasScreenState extends State<DrawingCanvasScreen> {
  final List<DrawingStroke> _strokes = [];
  Color _selectedColor = const Color(0xFFFF2A5F);
  double _brushSize = 9.0;

  final _palette = [
    {'color': const Color(0xFFFF2A5F), 'name': 'Pink Red'},
    {'color': const Color(0xFF00B4D8), 'name': 'Sky Blue'},
    {'color': const Color(0xFF06D6A0), 'name': 'Mint Green'},
    {'color': const Color(0xFFFFB703), 'name': 'Sunny Yellow'},
    {'color': const Color(0xFF7209B7), 'name': 'Magic Purple'},
    {'color': const Color(0xFFFF5400), 'name': 'Bright Orange'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Magic Slate'),
        actions: [
          IconButton(
            tooltip: 'Undo',
            onPressed: _strokes.isNotEmpty
                ? () {
                    VoiceNarrator.speak('Undo');
                    setState(() => _strokes.removeLast());
                  }
                : null,
            icon: const Icon(Icons.undo_rounded),
          ),
          IconButton(
            tooltip: 'Clear Board',
            onPressed: () {
              VoiceNarrator.speak('Board cleared! Ready for a new drawing.');
              setState(() => _strokes.clear());
            },
            icon: const Icon(Icons.delete_outline_rounded),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: _selectedColor, width: 5),
                boxShadow: [
                  BoxShadow(
                    color: _selectedColor.withOpacity(0.2),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(25),
                child: GestureDetector(
                  onPanStart: (details) {
                    setState(() {
                      _strokes.add(
                        DrawingStroke(
                          points: [details.localPosition],
                          color: _selectedColor,
                          strokeWidth: _brushSize,
                        ),
                      );
                    });
                  },
                  onPanUpdate: (details) {
                    setState(() {
                      _strokes.last.points.add(details.localPosition);
                    });
                  },
                  child: CustomPaint(
                    painter: KidsSketchPainter(strokes: _strokes),
                    size: Size.infinite,
                  ),
                ),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
            ),
            child: SafeArea(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: _palette.map((item) {
                      final color = item['color'] as Color;
                      final name = item['name'] as String;
                      final isSelected = _selectedColor == color;
                      return GestureDetector(
                        onTap: () {
                          VoiceNarrator.speak(name);
                          setState(() => _selectedColor = color);
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          width: isSelected ? 46 : 38,
                          height: isSelected ? 46 : 38,
                          decoration: BoxDecoration(
                            color: color,
                            shape: BoxShape.circle,
                            border: isSelected
                                ? Border.all(color: Colors.black, width: 3)
                                : null,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      const Text(
                        'Brush:',
                        style: TextStyle(fontWeight: FontWeight.w900),
                      ),
                      Expanded(
                        child: Slider(
                          value: _brushSize,
                          min: 4,
                          max: 22,
                          activeColor: _selectedColor,
                          onChanged: (val) => setState(() => _brushSize = val),
                        ),
                      ),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFF9E00),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                        onPressed: () {
                          widget.onSaveArt();
                          VoiceNarrator.speak(
                            'Wow! Amazing artwork! You won three shiny stars!',
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Awesome Artwork! You earned +3 Stars! ⭐',
                              ),
                            ),
                          );
                        },
                        icon: const Icon(Icons.star_rounded),
                        label: const Text(
                          'Claim Stars',
                          style: TextStyle(fontWeight: FontWeight.w900),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class KidsSketchPainter extends CustomPainter {
  final List<DrawingStroke> strokes;

  KidsSketchPainter({required this.strokes});

  @override
  void paint(Canvas canvas, Size size) {
    for (final stroke in strokes) {
      final paint = Paint()
        ..color = stroke.color
        ..strokeCap = StrokeCap.round
        ..strokeWidth = stroke.strokeWidth;

      for (int i = 0; i < stroke.points.length - 1; i++) {
        canvas.drawLine(stroke.points[i], stroke.points[i + 1], paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant KidsSketchPainter oldDelegate) => true;
}

// ==========================================
// 5. TALKING PICTURE QUIZ SCREEN
// ==========================================
class QuizChallengeScreen extends StatefulWidget {
  final Function(int stars) onQuizComplete;

  const QuizChallengeScreen({super.key, required this.onQuizComplete});

  @override
  State<QuizChallengeScreen> createState() => _QuizChallengeScreenState();
}

class _QuizChallengeScreenState extends State<QuizChallengeScreen> {
  int _questionIndex = 0;
  int _score = 0;
  int? _selectedOption;
  bool _answered = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        VoiceNarrator.speak(LearningRepository.quizQuestions[0].question);
      }
    });
  }

  void _submitAnswer(int index) {
    if (_answered) return;
    final currentQ = LearningRepository.quizQuestions[_questionIndex];
    final chosenWord = currentQ.options[index];
    final correctWord = currentQ.options[currentQ.correctIndex];

    setState(() {
      _selectedOption = index;
      _answered = true;
      if (index == currentQ.correctIndex) {
        _score++;
        VoiceNarrator.speak('Yay! $chosenWord is correct! Great job!');
      } else {
        VoiceNarrator.speak(
          'Oops! You picked $chosenWord. The right answer is $correctWord.',
        );
      }
    });
  }

  void _nextQuestion() {
    if (_questionIndex < LearningRepository.quizQuestions.length - 1) {
      setState(() {
        _questionIndex++;
        _selectedOption = null;
        _answered = false;
      });
      VoiceNarrator.speak(
        LearningRepository.quizQuestions[_questionIndex].question,
      );
    } else {
      final earnedStars = _score * 2;
      widget.onQuizComplete(earnedStars);
      VoiceNarrator.speak(
        'Congratulations! You finished the quiz and won $earnedStars stars!',
      );
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
          title: const Text(
            'Quiz Completed! 🎉',
            textAlign: TextAlign.center,
            style: TextStyle(fontWeight: FontWeight.w900, fontSize: 24),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.emoji_events_rounded,
                color: Color(0xFFFFB703),
                size: 76,
              ),
              const SizedBox(height: 12),
              Text(
                'You scored $_score out of ${LearningRepository.quizQuestions.length}!',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Reward: +$earnedStars Shiny Stars ⭐',
                style: const TextStyle(
                  fontSize: 17,
                  color: Color(0xFFFF2A5F),
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          actions: [
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF06D6A0),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 34,
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                child: const Text(
                  'Back to Home',
                  style: TextStyle(fontWeight: FontWeight.w900),
                ),
              ),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final question = LearningRepository.quizQuestions[_questionIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Quiz (${_questionIndex + 1}/${LearningRepository.quizQuestions.length})',
        ),
        actions: [
          IconButton(
            tooltip: 'Repeat Question',
            onPressed: () => VoiceNarrator.speak(question.question),
            icon: const Icon(Icons.volume_up_rounded, size: 28),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(26),
              child: Image.network(
                question.imageUrl,
                height: 185,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 18),
            GestureDetector(
              onTap: () => VoiceNarrator.speak(question.question),
              child: Text(
                question.question,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF1E1E2C),
                ),
              ),
            ),
            const SizedBox(height: 18),
            ...List.generate(question.options.length, (idx) {
              Color btnColor = Colors.white;
              Color textColor = const Color(0xFF1E1E2C);

              if (_answered) {
                if (idx == question.correctIndex) {
                  btnColor = const Color(0xFF06D6A0);
                  textColor = Colors.white;
                } else if (idx == _selectedOption) {
                  btnColor = const Color(0xFFFF2A5F);
                  textColor = Colors.white;
                }
              }

              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: btnColor,
                      foregroundColor: textColor,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    onPressed: () => _submitAnswer(idx),
                    child: Text(
                      question.options[idx],
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ),
              );
            }),
            const Spacer(),
            if (_answered)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF3A86FF),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(22),
                    ),
                  ),
                  onPressed: _nextQuestion,
                  child: Text(
                    _questionIndex < LearningRepository.quizQuestions.length - 1
                        ? 'Next Question'
                        : 'Finish Quiz',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
