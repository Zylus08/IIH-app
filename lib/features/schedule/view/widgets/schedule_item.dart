import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:india_israel_hack_app/core/widgets/text_16.dart';
import 'package:india_israel_hack_app/features/schedule/model/schedule_event.dart';

class ScheduleItem extends StatelessWidget {
  const ScheduleItem({super.key});

  Future<List<ScheduleEvent>> fetchSchedule() async {
    final snapshot = await FirebaseFirestore.instance
        .collection('schedule')
        .get();
    final events = snapshot.docs
        .map((doc) => ScheduleEvent.fromMap(doc.data()))
        .toList();

    // Sort events by time
    events.sort((a, b) {
      final aTime = a.parsedTime;
      final bTime = b.parsedTime;

      // If both have valid times, sort by time
      if (aTime != null && bTime != null) {
        return aTime.compareTo(bTime);
      }

      // If only one has a valid time, prioritize it
      if (aTime != null && bTime == null) return -1;
      if (aTime == null && bTime != null) return 1;

      // If neither has a valid time, sort alphabetically by time string
      return a.time.compareTo(b.time);
    });

    return events;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black;

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: FutureBuilder<List<ScheduleEvent>>(
        future: fetchSchedule(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          final events = snapshot.data!;
          return ListView.builder(
            itemCount: events.length,
            itemBuilder: (context, index) {
              final event = events[index];
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 45,
                    child: Column(
                      children: [
                        Container(
                          width: 45,
                          height: 45,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.purple, width: 2),
                            color: isDark ? Colors.black : Colors.white,
                          ),
                          child: Center(child: Icon(event.icon, size: 24)),
                        ),
                        if (index != events.length - 1)
                          Container(width: 2, height: 40, color: Colors.purple),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text16(
                            text: event.title,
                            color: textColor,
                            fontWeight: FontWeight.bold,
                          ),
                          const SizedBox(height: 3),
                          Text16(
                            text: event.time,
                            fontSize: 14,
                            color: textColor,
                            fontWeight: FontWeight.w400,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
