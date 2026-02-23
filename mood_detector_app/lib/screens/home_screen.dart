import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mood_detector_app/utils/app_colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo/Illustration
              Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.emoji_emotions_outlined,
                  size: 100,
                  color: AppColors.primary,
                ),
              )
              .animate()
              .scale(duration: 800.ms)
              .shake(duration: 1000.ms),
              
              const SizedBox(height: 40),
              
              // Titre
              Text(
                'Mood Detector',
                style: GoogleFonts.poppins(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              )
              .animate()
              .fadeIn(duration: 500.ms),
              
              const SizedBox(height: 10),
              
              // Sous-titre
              Text(
                'Détectez votre humeur\net découvrez des suggestions alimentaires',
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  color: AppColors.textSecondary,
                ),
              )
              .animate()
              .fadeIn(delay: 200.ms, duration: 500.ms),
              
              const SizedBox(height: 60),
              
              // Bouton principal
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/camera');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 5,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.camera_alt,
                      color: Colors.white,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      'Commencer l\'analyse',
                      style: GoogleFonts.poppins(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              )
              .animate()
              .scale(delay: 400.ms, duration: 500.ms),
              
              const SizedBox(height: 20),
              
              // Bouton secondaire
              TextButton(
                onPressed: () {
                  // Action pour utiliser une image existante
                  Navigator.pushNamed(context, '/camera');
                },
                child: Text(
                  'Utiliser une photo existante',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: AppColors.primary,
                    decoration: TextDecoration.underline,
                  ),
                ),
              )
              .animate()
              .fadeIn(delay: 600.ms, duration: 500.ms),
              
              const SizedBox(height: 40),
              
              // Informations
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: AppColors.primary.withOpacity(0.1),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.info_outline,
                      color: AppColors.primary,
                      size: 20,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'L\'analyse est simulée - Aucune donnée n\'est envoyée à un serveur',
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: AppColors.textSecondary,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              )
              .animate()
              .fadeIn(delay: 800.ms, duration: 500.ms),
            ],
          ),
        ),
      ),
    );
  }
}