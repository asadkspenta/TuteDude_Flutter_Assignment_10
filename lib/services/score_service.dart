import 'package:cloud_firestore/cloud_firestore.dart';

class ScoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> saveScore({
    required String userId,
    required String name,
    required int score,
    required int total,
  }) async {
    await _db.collection('scores').add({
      'userId': userId,
      'name': name,
      'score': score,
      'total': total,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}
