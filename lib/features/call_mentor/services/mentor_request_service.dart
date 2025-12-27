import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/mentor_request.dart';

class MentorRequestService {
  final _db = FirebaseFirestore.instance;
  static const String _oneSignalAppId = 'one_signal_app_id';
  static const String _restApiKey =
      'rest_api_key';

  Future<void> createRequest(MentorRequest request) async {
    // Save to Firestore
    await _db.collection('mentor_requests').add(request.toMap());

    // Send notification to admins
    await _sendAdminNotification(request.userName);
  }

  Future<void> _sendAdminNotification(String userName) async {
    try {
      final response = await http.post(
        Uri.parse('https://onesignal.com/api/v1/notifications'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Basic $_restApiKey',
        },
        body: jsonEncode({
          'app_id': _oneSignalAppId,
          'included_segments': ['Subscribed Users'],
          'filters': [
            {'field': 'tag', 'key': 'role', 'relation': '=', 'value': 'admin'},
          ],
          'headings': {'en': 'New Mentor Request'},
          'contents': {'en': 'New call a mentor request by $userName'},
          'data': {'type': 'mentor_request', 'userName': userName},
        }),
      );

      if (response.statusCode == 200) {
        SnackBar(
          content: Text('Mentor request created and notification sent.'),
          duration: const Duration(seconds: 3),
        );
      } else {
        SnackBar(
          content: Text('Failed to send notification: ${response.statusCode}'),
          duration: const Duration(seconds: 3),
        );
      }
    } catch (e) {
      SnackBar(
        content: Text('Error sending admin notification: $e'),
        duration: const Duration(seconds: 3),
      );
    }
  }

  // Note: getRequests() and resolveRequest() methods have been removed
  // as mentor requests should only be visible and managed in the admin app
  // This user-facing app only creates requests and sends notifications to admins
}
