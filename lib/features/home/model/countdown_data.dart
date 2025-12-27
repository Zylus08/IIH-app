class CountdownData {
  final String text;
  final DateTime countdownToTarget;

  CountdownData({required this.text, required this.countdownToTarget});

  factory CountdownData.fromMap(Map<String, dynamic> map) {
    return CountdownData(
      text: map['text'] ?? '',
      countdownToTarget: map['countdownToTarget'].toDate(),
    );
  }
} 