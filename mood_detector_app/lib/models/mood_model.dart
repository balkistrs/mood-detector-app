class Mood {
  final String mood;
  final double confidence;
  final List<String> foodSuggestions;
  final String? imagePath;

  Mood({
    required this.mood,
    required this.confidence,
    required this.foodSuggestions,
    this.imagePath,
  });

  factory Mood.fromJson(Map<String, dynamic> json) {
    return Mood(
      mood: json['mood'] ?? 'Neutre',
      confidence: (json['confidence'] ?? 0.0).toDouble(),
      foodSuggestions: List<String>.from(json['foodSuggestions'] ?? []),
      imagePath: json['imagePath'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'mood': mood,
      'confidence': confidence,
      'foodSuggestions': foodSuggestions,
      'imagePath': imagePath,
    };
  }
}

class FoodSuggestion {
  final String name;
  final String description;
  final String emoji;

  FoodSuggestion({
    required this.name,
    required this.description,
    required this.emoji,
  });
}