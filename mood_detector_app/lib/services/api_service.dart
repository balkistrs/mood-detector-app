import 'package:mood_detector_app/models/mood_model.dart';

class ApiService {
  // Service d'analyse simulée (sans backend)
  
  static Mood getMockAnalysis() {
    // Liste des émotions possibles
    final emotions = [
      'Heureux', 'Triste', 'En colère', 'Calme', 
      'Stressé', 'Fatigué', 'Énergique', 'Neutre'
    ];
    
    // Générer une émotion aléatoire basée sur l'heure actuelle
    final randomIndex = DateTime.now().second % emotions.length;
    final emotion = emotions[randomIndex];
    
    // Générer un pourcentage de confiance réaliste
    final confidence = 70.0 + (DateTime.now().millisecond % 30);
    
    return Mood(
      mood: emotion,
      confidence: confidence,
      foodSuggestions: _getFoodSuggestionsForMood(emotion),
    );
  }
  
  static List<String> _getFoodSuggestionsForMood(String mood) {
    final foodSuggestions = {
      'Heureux': [
        'Sushi festif',
        'Chocolat noir',
        'Fruits frais',
        'Glace à la vanille',
        'Pizza Margherita'
      ],
      'Triste': [
        'Chocolat chaud',
        'Soupe à l\'oignon',
        'Purée maison',
        'Tarte aux pommes',
        'Thé à la camomille'
      ],
      'En colère': [
        'Thé vert calmant',
        'Smoothie détox',
        'Salade fraîche',
        'Eau citronnée',
        'Biscuits à l\'avoine'
      ],
      'Calme': [
        'Thé vert matcha',
        'Bowl de quinoa',
        'Saumon grillé',
        'Avocat toast',
        'Fruits secs'
      ],
      'Stressé': [
        'Chocolat noir 70%',
        'Thé à la lavande',
        'Noix et amandes',
        'Banane',
        'Yogourt grec'
      ],
      'Fatigué': [
        'Café espresso',
        'Smoothie énergisant',
        'Pâtes complètes',
        'Œufs brouillés',
        'Jus d\'orange frais'
      ],
      'Énergique': [
        'Smoothie protéiné',
        'Poulet grillé',
        'Riz complet',
        'Légumes vapeur',
        'Fruits rouges'
      ],
      'Neutre': [
        'Salade César',
        'Sandwich club',
        'Omelette aux herbes',
        'Soupe du jour',
        'Fruits de saison'
      ],
    };
    
    return foodSuggestions[mood] ?? [
      'Plat équilibré',
      'Légumes variés',
      'Source de protéines',
      'Fruits frais'
    ];
  }
}