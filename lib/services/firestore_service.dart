import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Submit a complaint
  Future<void> addComplaint(String text) async {
    await _db.collection("complaints").add({
      "complaint": text,
      "timestamp": Timestamp.now(),
    });
  }

  // Get real-time complaints
  Stream<QuerySnapshot> getComplaints() {
    return _db.collection("complaints").orderBy("timestamp", descending: true).snapshots();
  }

  // Get real-time alerts
  Stream<QuerySnapshot> getAlerts() {
    return _db.collection("alerts").orderBy("timestamp", descending: true).snapshots();
  }

  // Add an alert (admin usage)
  Future<void> addAlert(String title, String message) async {
    await _db.collection("alerts").add({
      "title": title,
      "message": message,
      "timestamp": Timestamp.now(),
    });
  }
}
