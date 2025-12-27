import 'package:flutter/material.dart';

class ScheduleEvent {
  final String title;
  final String time;
  final int iconCode;

  ScheduleEvent({
    required this.title,
    required this.time,
    required this.iconCode,
  });

  factory ScheduleEvent.fromMap(Map<String, dynamic> map) {
    return ScheduleEvent(
      title: map['title'] ?? '',
      time: map['time'] ?? '',
      iconCode: map['icon'] ?? Icons.event.codePoint,
    );
  }

  IconData get icon => IconData(iconCode, fontFamily: 'MaterialIcons');

  // Helper method to parse time for sorting
  DateTime? get parsedTime {
    try {
      // Handle different time formats
      String timeStr = time.trim();

      // Remove common suffixes/prefixes
      timeStr = timeStr.replaceAll(RegExp(r'\s*(AM|PM|am|pm)\s*'), '');
      timeStr = timeStr.replaceAll(
        RegExp(r'^\s*-\s*'),
        '',
      ); // Remove leading dash

      // Extract time pattern (HH:MM or H:MM)
      final timeMatch = RegExp(r'(\d{1,2}):(\d{2})').firstMatch(timeStr);
      if (timeMatch != null) {
        int hour = int.parse(timeMatch.group(1)!);
        int minute = int.parse(timeMatch.group(2)!);

        // Handle AM/PM if present in original string
        if (time.toLowerCase().contains('pm') && hour != 12) {
          hour += 12;
        } else if (time.toLowerCase().contains('am') && hour == 12) {
          hour = 0;
        }

        return DateTime(2025, 1, 1, hour, minute);
      }

      // Try to extract just hour if no minutes specified
      final hourMatch = RegExp(
        r'(\d{1,2})(?:\s*(AM|PM|am|pm))?',
      ).firstMatch(timeStr);
      if (hourMatch != null) {
        int hour = int.parse(hourMatch.group(1)!);
        String? period = hourMatch.group(2)?.toLowerCase();

        if (period == 'pm' && hour != 12) {
          hour += 12;
        } else if (period == 'am' && hour == 12) {
          hour = 0;
        }

        return DateTime(2025, 1, 1, hour, 0);
      }

      return null;
    } catch (e) {
      return null;
    }
  }
}
