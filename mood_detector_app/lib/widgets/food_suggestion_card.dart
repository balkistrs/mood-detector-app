import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_detector_app/utils/app_colors.dart';

class FoodSuggestionCard extends StatelessWidget {
  final String foodName;
  final int index;

  const FoodSuggestionCard({
    super.key,
    required this.foodName,
    required this.index,
  });

  String getEmojiForFood(String food) {
    if (food.toLowerCase().contains('sushi')) return '🍣';
    if (food.toLowerCase().contains('chocolat')) return '🍫';
    if (food.toLowerCase().contains('fruit')) return '🍎';
    if (food.toLowerCase().contains('thé')) return '🍵';
    if (food.toLowerCase().contains('soupe')) return '🥣';
    if (food.toLowerCase().contains('salade')) return '🥗';
    if (food.toLowerCase().contains('pizza')) return '🍕';
    if (food.toLowerCase().contains('burger')) return '🍔';
    if (food.toLowerCase().contains('café')) return '☕';
    if (food.toLowerCase().contains('glace')) return '🍦';
    if (food.toLowerCase().contains('pâtes')) return '🍝';
    if (food.toLowerCase().contains('œuf')) return '🍳';
    return '🍽️';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Numéro
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.primary,
                width: 2,
              ),
            ),
            child: Center(
              child: Text(
                '$index',
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ),
          ),
          
          const SizedBox(width: 15),
          
          // Emoji
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: AppColors.background,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                getEmojiForFood(foodName),
                style: const TextStyle(fontSize: 24),
              ),
            ),
          ),
          
          const SizedBox(width: 15),
          
          // Nom du plat
          Expanded(
            child: Text(
              foodName,
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          
          const SizedBox(width: 10),
          
          // Icône d'info
          Icon(
            Icons.arrow_forward_ios,
            color: AppColors.primary.withOpacity(0.5),
            size: 16,
          ),
        ],
      ),
    );
  }
}