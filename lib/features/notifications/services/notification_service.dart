import 'dart:convert';
import 'package:http/http.dart' as http;
import '../model/notification_model.dart';

class NotificationService {
  static const String _oneSignalAppId = 'be3c3ff6-3e14-40bf-a99d-fb50c424b374';
  static const String _restApiKey = 'rest_api_key';

  Future<List<NotificationModel>> fetchSentNotifications() async {
    final response = await http.get(
      Uri.parse('https://onesignal.com/api/v1/notifications?app_id=$_oneSignalAppId'),
      headers: {
        'Authorization': 'Basic $_restApiKey',
      },
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List notifications = data['notifications'];
      
      // Filter out mentor request notifications
      final filteredNotifications = notifications.where((n) {
        final title = n['headings']?['en'] ?? '';
        // Exclude any notification with "New Mentor Request" in the title
        return !title.contains('New Mentor Request');
      }).toList();
      
      return filteredNotifications.map<NotificationModel>((n) => NotificationModel(
        title: n['headings']?['en'] ?? '',
        message: n['contents']?['en'] ?? '',
        sentAt: DateTime.fromMillisecondsSinceEpoch((n['queued_at'] ?? 0) * 1000),
      )).toList();
    }
    return [];
  }
}
