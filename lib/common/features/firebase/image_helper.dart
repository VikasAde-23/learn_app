import 'dart:convert'; 
import 'dart:io'; 
import 'dart:typed_data';
import 'package:image/image.dart' as img; 

class ImageHelper {
  // Converts an image file into a compressed Base64 string
  // 1 Read file as bytes
  // 2 Decode bytes into image object
  // 3 Resize image to reduce size
  // 4 Compress image JPEG quality
  // 5 Convert to Base64 string
  static Future<String> fileToBase64(File file) async {
    // Read image file into raw bytes
    final bytes = await file.readAsBytes();

    // Decode bytes into an image object (for processing)
    img.Image? image = img.decodeImage(bytes);

    // Safety check: if decoding fails, throw error
    if (image == null) {
      throw Exception("Invalid image file");
    }

    // Resize image to width = 300px (maintains aspect ratio)
    // This helps reduce file size significantly
    img.Image resized = img.copyResize(image, width: 300);

    // Compress the image as JPEG with 70% quality
    // Lower quality = smaller size
    final compressedBytes = img.encodeJpg(resized, quality: 70);

    // Convert compressed image bytes into Base64 string
    return base64Encode(compressedBytes);
  }

  // Converts a Base64 string back into image bytes
  // Useful for displaying images using Image.memory()
  static Uint8List base64ToImage(String base64String) {
    // Decode Base64 string into raw bytes
    return base64Decode(base64String);
  }
}
