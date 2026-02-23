import 'package:flutter/material.dart';
import 'package:mood_detector_app/models/mood_model.dart';
import 'package:mood_detector_app/services/api_service.dart';

class MoodProvider extends ChangeNotifier {
  Mood? _currentMood;
  String? _error;
  bool _isLoading = false;

  Mood? get currentMood => _currentMood;
  String? get error => _error;
  bool get isLoading => _isLoading;

  Future<void> analyzeImage(String imagePath) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      // Simuler une analyse d'image
      await Future.delayed(const Duration(seconds: 2));

      _currentMood = ApiService.getMockAnalysis();
      
      // Ajouter le chemin de l'image
      _currentMood = Mood(
        mood: _currentMood!.mood,
        confidence: _currentMood!.confidence,
        foodSuggestions: _currentMood!.foodSuggestions,
        imagePath: imagePath,
      );

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'Erreur d\'analyse: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> analyzeMockImage() async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      // Simuler une analyse d'image
      await Future.delayed(const Duration(seconds: 2));

      _currentMood = ApiService.getMockAnalysis();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = 'Erreur d\'analyse: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearMood() {
    _currentMood = null;
    _error = null;
    notifyListeners();
  }

  void setCurrentMood({
    required String mood,
    required double confidence,
    required String imagePath,
    required List<String> foodSuggestions,
  }) {
    _currentMood = Mood(
      mood: mood,
      confidence: confidence,
      foodSuggestions: foodSuggestions,
      imagePath: imagePath,
    );
    notifyListeners();
  }
}