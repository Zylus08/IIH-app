import 'package:cloud_firestore/cloud_firestore.dart';

class MentorRequest {
  final String id;
  final String userId;
  final String userName;
  final String room;
  final String problemSet;
  final String status;
  final String? resolvedBy;
  final DateTime timestamp;

  MentorRequest({
    required this.id,
    required this.userId,
    required this.userName,
    required this.room,
    required this.problemSet,
    required this.status,
    this.resolvedBy,
    required this.timestamp,
  });

  factory MentorRequest.fromMap(String id, Map<String, dynamic> data) {
    return MentorRequest(
      id: id,
      userId: data['userId'],
      userName: data['userName'],
      room: data['room'],
      problemSet: data['problemSet'],
      status: data['status'],
      resolvedBy: data['resolvedBy'],
      timestamp: (data['timestamp'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'userName': userName,
      'room': room,
      'problemSet': problemSet,
      'status': status,
      'resolvedBy': resolvedBy,
      'timestamp': timestamp,
    };
  }
}
