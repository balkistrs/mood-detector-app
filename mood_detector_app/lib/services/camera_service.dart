import 'package:image_picker/image_picker.dart';

class CameraService {
  static final ImagePicker _picker = ImagePicker();

  static Future<String?> captureImage() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );
      return image?.path;
    } catch (e) {
      print('Erreur de capture: ${e.toString()}');
      return null;
    }
  }

  static Future<String?> takePhoto() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.camera,
        imageQuality: 85,
      );
      return image?.path;
    } catch (e) {
      print('Erreur de photo: ${e.toString()}');
      return null;
    }
  }
}