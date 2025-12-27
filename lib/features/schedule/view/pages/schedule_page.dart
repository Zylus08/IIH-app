import 'package:flutter/material.dart';
import 'package:india_israel_hack_app/core/navigation/view/drawer_scaffold.dart';
import 'package:india_israel_hack_app/core/widgets/text_16.dart';
import 'package:india_israel_hack_app/features/schedule/view/widgets/schedule_item.dart';

class ScheduleScreen extends StatelessWidget {
  const ScheduleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black;
    return DrawerScaffold(
      appBar: AppBar(
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, size: 36),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: Text16(
          text: 'Hackathon Schedule',
          color: textColor,
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: SafeArea(
        child: ScheduleItem()
      ),
    );
  }
}
