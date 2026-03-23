import 'dart:io'; 
import 'package:firebase_storage/firebase_storage.dart';

class FirebaseStorageHelper {
  // Uploads a partner image to Firebase Storage
  // 1 Generate a unique file name using timestamp
  // 2 Create a storage reference path in Firebase
  // 3 Upload the file to Firebase Storage
  // 4 Retrieve and return the download URL
  static Future<String> uploadPartnerImage(File file) async {
    // Generate a unique file name using current timestamp
    // This avoids overwriting existing files
    final fileName = DateTime.now().millisecondsSinceEpoch.toString();

    // Create a reference path in Firebase Storage
    // File will be stored under partners folder
    final ref = FirebaseStorage.instance.ref().child('partners/$fileName.jpg');

    // Upload the file to Firebase Storage
    // This is an async operation network call
    await ref.putFile(file);

    // Get the public download URL of the uploaded image
    // This URL can be stored in DB or used in ui
    return await ref.getDownloadURL();
  }
}
