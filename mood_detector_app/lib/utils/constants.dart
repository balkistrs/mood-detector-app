class AppConstants {
  // API endpoints
  static const String baseUrl = 'http://localhost:5000';
  static const String analyzeEndpoint = '/api/analyze';
  
  // App info
  static const String appName = 'Mood Detector AI';
  static const String appVersion = '1.0.0';
  
  // Emotion emojis
  static const Map<String, String> emotionEmojis = {
    'happy': '😊',
    'sad': '😢',
    'angry': '😠',
    'fear': '😨',
    'surprise': '😲',
    'neutral': '😐',
    'disgust': '🤢',
  };
  
  // Emotion names in French
  static const Map<String, String> emotionNames = {
    'happy': 'Heureux',
    'sad': 'Triste',
    'angry': 'En colère',
    'fear': 'Stressé',
    'surprise': 'Surpris',
    'neutral': 'Neutre',
    'disgust': 'Dégoûté',
  };
}
