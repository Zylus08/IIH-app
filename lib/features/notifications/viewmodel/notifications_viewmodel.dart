import 'package:flutter/material.dart';
import '../services/notification_service.dart';
import '../model/notification_model.dart';

class NotificationViewModel extends ChangeNotifier {
  final NotificationService _service = NotificationService();

  List<NotificationModel> _notifications = [];
  List<NotificationModel> get notifications => _notifications;

  Future<void> loadNotifications() async {
    _notifications = await _service.fetchSentNotifications();
    notifyListeners();
  }
}