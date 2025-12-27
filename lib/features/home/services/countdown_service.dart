import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:india_israel_hack_app/features/home/model/countdown_data.dart';

class CountdownService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<CountdownData> getCountdownData() async {
    try {
      final snapshot = await _firestore.collection('countdown').limit(1).get();
      if (snapshot.docs.isNotEmpty) {
        final doc = snapshot.docs.first;
        return CountdownData.fromMap(doc.data());
      } else {
        throw Exception('No countdown data found');
      }
    } catch (e) {
      throw Exception('Error fetching countdown data: $e');
    }
  }
} 