import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:confetti/confetti.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_detector_app/providers/mood_provider.dart';
import 'package:mood_detector_app/widgets/mood_card.dart';
import 'package:mood_detector_app/widgets/food_suggestion_card.dart';
import 'package:mood_detector_app/utils/app_colors.dart';

class ResultsScreen extends StatefulWidget {
  const ResultsScreen({super.key});

  @override
  _ResultsScreenState createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen> {
  late ConfettiController _confettiController;
  bool _showConfetti = false;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 3));
    
    // Démarrer les confettis après un court délai
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        setState(() {
          _showConfetti = true;
        });
        _confettiController.play();
      }
    });
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  String getMoodEmoji(String mood) {
    final emojiMap = {
      'Heureux': '😊',
      'Triste': '😢',
      'En colère': '😠',
      'Calme': '😌',
      'Stressé': '😰',
      'Fatigué': '😴',
      'Énergique': '💪',
      'Neutre': '😐',
    };
    return emojiMap[mood] ?? '😊';
  }

  @override
  Widget build(BuildContext context) {
    final moodProvider = Provider.of<MoodProvider>(context);
    final mood = moodProvider.currentMood;

    if (mood == null) {
      return Scaffold(
        backgroundColor: AppColors.background,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.error_outline,
                size: 60,
                color: AppColors.primary,
              ),
              const SizedBox(height: 20),
              Text(
                'Aucune analyse disponible',
                style: GoogleFonts.poppins(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/camera');
                },
                child: const Text('Retour à la capture'),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // En-tête
                  Row(
                    children: [
                      IconButton(
                        icon: Icon(
                          Icons.arrow_back,
                          color: AppColors.primary,
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                      Expanded(
                        child: Center(
                          child: Text(
                            'Résultats d\'analyse',
                            style: GoogleFonts.poppins(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 48), // Pour l'équilibre
                    ],
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Carte d'humeur
                  MoodCard(
                    mood: mood.mood,
                    confidence: mood.confidence,
                    emoji: getMoodEmoji(mood.mood),
                  )
                  .animate()
                  .slideX(duration: 500.ms),
                  
                  const SizedBox(height: 30),
                  
                  // Titre suggestions
                  Text(
                    'Suggestions alimentaires',
                    style: GoogleFonts.poppins(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      color: AppColors.primary,
                    ),
                  )
                  .animate()
                  .fadeIn(delay: 200.ms, duration: 500.ms),
                  
                  const SizedBox(height: 10),
                  
                  Text(
                    'Basées sur votre humeur actuelle',
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: AppColors.textSecondary,
                    ),
                  )
                  .animate()
                  .fadeIn(delay: 300.ms, duration: 500.ms),
                  
                  const SizedBox(height: 20),
                  
                  // Liste des suggestions
                  ...mood.foodSuggestions.asMap().entries.map((entry) {
                    final index = entry.key;
                    final food = entry.value;
                    return Padding(
                      padding: EdgeInsets.only(bottom: 15),
                      child: FoodSuggestionCard(
                        foodName: food,
                        index: index + 1,
                      )
                      .animate()
                      .slideX(
                        delay: (400 + (index * 100)).ms,
                        duration: 500.ms,
                      ),
                    );
                  }).toList(),
                  
                  const SizedBox(height: 30),
                  
                  // Actions
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pushReplacementNamed(context, '/camera');
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.refresh,
                                color: Colors.white,
                              ),
                              const SizedBox(width: 10),
                              Text(
                                'Nouvelle analyse',
                                style: GoogleFonts.poppins(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  )
                  .animate()
                  .scale(delay: 800.ms, duration: 500.ms),
                  
                  const SizedBox(height: 20),
                  
                  // Note
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppColors.primary.withOpacity(0.1),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          color: AppColors.primary,
                          size: 20,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Ces suggestions sont fournies à titre indicatif. Consultez un professionnel de santé pour des conseils personnalisés.',
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                  .animate()
                  .fadeIn(delay: 900.ms, duration: 500.ms),
                ],
              ),
            ),
          ),
          
          // Confettis
          if (_showConfetti)
            Align(
              alignment: Alignment.topCenter,
              child: ConfettiWidget(
                confettiController: _confettiController,
                blastDirectionality: BlastDirectionality.explosive,
                shouldLoop: false,
                colors: const [
                  Colors.green,
                  Colors.blue,
                  Colors.pink,
                  Colors.orange,
                  Colors.purple,
                ],
                emissionFrequency: 0.05,
                numberOfParticles: 20,
                maxBlastForce: 100,
                minBlastForce: 80,
              ),
            ),
        ],
      ),
    );
  }
}