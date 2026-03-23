import 'package:cloud_firestore/cloud_firestore.dart';

//  This is a utility class to interact with Firebase Firestore
// Accessing partners collection
// Fetching partners data
class FirestoreHelper {
  // Reference to partners collection in Firestore
  static final partners = FirebaseFirestore.instance.collection("partners");

  // getPartners()
  //  Fetches all documents from partners collection
  // Converts each document into Map<String, dynamic>
  // Adds document ID into the map
  // Returns list of partner data
  static Future<List<Map<String, dynamic>>> getPartners() async {
    // Fetch all documents from Firestore collection
    final snapshot = await partners
        // for descending oreder
        .orderBy("createdAt", descending: false)
        .get();

    // Convert documents into list of maps
    return snapshot.docs.map((doc) {
      // Get document data
      final data = doc.data();

      // Add document id manually important for edit / delete
      data["id"] = doc.id;

      return data;
    }).toList();
  }
}
