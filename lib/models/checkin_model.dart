import 'package:cloud_firestore/cloud_firestore.dart';

class CheckIn {
  final String? id;
  final String businessName;
  final String note;
  final DateTime createdAt;
  final String photoUrl;
  final double lat;
  final double lng;
  final String createdBy;
  final String queueStatus;
  final String patientType;
  final String proofLabel;

  CheckIn({
    this.id,
    required this.businessName,
    required this.note,
    required this.createdAt,
    required this.photoUrl,
    required this.lat,
    required this.lng,
    required this.createdBy,
    required this.queueStatus,
    required this.patientType,
    required this.proofLabel,
  });

  factory CheckIn.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return CheckIn(
      id: doc.id,
      businessName: data['businessName'] ?? '',
      note: data['note'] ?? '',
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      photoUrl: data['photoUrl'] ?? '',
      lat: data['lat'] ?? 0.0,
      lng: data['lng'] ?? 0.0,
      createdBy: data['createdBy'] ?? '',
      queueStatus: data['queueStatus'] ?? '',
      patientType: data['patientType'] ?? '',
      proofLabel: data['proofLabel'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'businessName': businessName,
      'note': note,
      'createdAt': Timestamp.fromDate(createdAt),
      'photoUrl': photoUrl,
      'lat': lat,
      'lng': lng,
      'createdBy': createdBy,
      'queueStatus': queueStatus,
      'patientType': patientType,
      'proofLabel': proofLabel,
    };
  }
}