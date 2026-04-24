import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:io';
import 'dart:convert';
import '../models/checkin_model.dart';

class FirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String collectionName = 'clinic_visits';

  String convertImageToBase64(File imageFile) {
    final bytes = imageFile.readAsBytesSync();
    return base64Encode(bytes);
  }

  Future<String> saveCheckIn(CheckIn checkIn) async {
    try {
      final docRef = await _firestore
          .collection(collectionName)
          .add(checkIn.toMap());
      return docRef.id;
    } catch (e) {
      throw Exception('Failed to save check-in: $e');
    }
  }

  Stream<List<CheckIn>> getCheckIns() {
    return _firestore
        .collection(collectionName)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs
              .map((doc) => CheckIn.fromFirestore(doc))
              .toList();
        });
  }

  Future<void> deleteCheckIn(String docId, String photoUrl) async {
    try {
      await _firestore.collection(collectionName).doc(docId).delete();
    } catch (e) {
      throw Exception('Failed to delete check-in: $e');
    }
  }
}
