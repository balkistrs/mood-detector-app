import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class CameraScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    if (kIsWeb) {
      return _buildWebCameraScreen(context);
    } else if (Platform.isAndroid || Platform.isIOS) {
      return _buildMobileCameraScreen(context);
    } else {
      return _buildUnsupportedScreen(context);
    }
  }

  Widget _buildMobileCameraScreen(BuildContext context) {
    // Version Android/iOS - caméra automatique
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 20),
            Text('Activation de la caméra...'),
          ],
        ),
      ),
    );
  }

  Widget _buildWebCameraScreen(BuildContext context) {
    // Version Web - bouton nécessaire
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.camera_alt, size: 100),
            SizedBox(height: 20),
            Text('Cliquez pour autoriser la caméra'),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Ouvrir la caméra
              },
              child: Text('Activer la caméra'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUnsupportedScreen(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text('Plateforme non supportée'),
      ),
    );
  }
}