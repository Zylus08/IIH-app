class NotificationModel {
  final String title;
  final String message;
  final DateTime sentAt;

  NotificationModel({
    required this.title,
    required this.message,
    required this.sentAt,
  });

  Map<String, dynamic> toJson() => {
    'title': title,
    'message': message,
    'sentAt': sentAt.toIso8601String(),
  };

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      title: json['title'] ?? '',
      message: json['message'] ?? '',
      sentAt: DateTime.parse(json['sentAt'] ?? DateTime.now().toIso8601String()),
    );
  }
}
