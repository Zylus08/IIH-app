class CountdownModel {
  final int days;
  final int hours;
  final int minutes;
  final int seconds;
  final bool isExpired;

  CountdownModel({
    required this.days,
    required this.hours,
    required this.minutes,
    required this.seconds,
    required this.isExpired,
  });

  CountdownModel copyWith({
    int? days,
    int? hours,
    int? minutes,
    int? seconds,
    bool? isExpired,
  }) {
    return CountdownModel(
      days: days ?? this.days,
      hours: hours ?? this.hours,
      minutes: minutes ?? this.minutes,
      seconds: seconds ?? this.seconds,
      isExpired: isExpired ?? this.isExpired,
    );
  }
} 