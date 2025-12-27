// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:india_israel_hack_app/core/widgets/text_16.dart';
import 'package:india_israel_hack_app/core/widgets/button.dart';
import 'package:india_israel_hack_app/core/theme/app_pallete.dart';
import '../../viewmodel/call_mentor_viewmodel.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CallMentorPage extends StatefulWidget {
  const CallMentorPage({super.key});

  @override
  State<CallMentorPage> createState() => _CallMentorPageState();
}

class _CallMentorPageState extends State<CallMentorPage> {
  List<String> roomNames = [];
  @override
  void initState() {
    super.initState();
    fetchRoomNames();
  }

  Future<void> fetchRoomNames() async {
    try {
      final doc = await FirebaseFirestore.instance
          .collection('rooms')
          .doc('TYn0Dm1mrBdC28iv2Q5y')
          .get();
      final data = doc.data();
      if (data != null && data['rooms'] is List) {
        setState(() {
          roomNames = List<String>.from(data['rooms']);
        });
      }
    } catch (e) {
      // Optionally handle error, e.g. show a snackbar
    }
  }

  final List<String> problemSets = [
    'PS1',
    'PS2',
    'PS3',
    'PS4',
    'PS5',
    'PS6',
    'PS7',
  ];

  String? selectedRoom;
  String? selectedProblemSet;

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<CallMentorViewModel>(context, listen: false);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black;
    final bgColor = Theme.of(context).scaffoldBackgroundColor;
    return Scaffold(
      appBar: AppBar(
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: isDark
                ? Colors.white.withValues(alpha: 0.1)
                : Colors.black.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(12),
          ),
          child: IconButton(
            icon: Icon(Icons.arrow_back, color: textColor, size: 24),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        title: Text16(
          text: 'Call a Mentor',
          color: textColor,
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
        centerTitle: true,
        elevation: 0,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 8),
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.white.withValues(alpha: 0.1)
                  : Colors.black.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              icon: Icon(Icons.refresh, color: textColor, size: 24),
              tooltip: 'Refresh Requests',
              onPressed: () async {
                // Show loading indicator
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Row(
                      children: [
                        SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white,
                            ),
                          ),
                        ),
                        SizedBox(width: 12),
                        Text('Refreshing requests...'),
                      ],
                    ),
                    duration: Duration(seconds: 1),
                  ),
                );

                // Call refresh method from viewModel
                try {
                  await viewModel.refreshRequests();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Requests refreshed successfully!'),
                      backgroundColor: Colors.green,
                      duration: Duration(seconds: 2),
                    ),
                  );
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Failed to refresh requests: $e'),
                      backgroundColor: Colors.red,
                      duration: Duration(seconds: 3),
                    ),
                  );
                }
              },
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Container(
          color: bgColor,
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Centered gradient text for Team Alpha
              Center(
                child: ShaderMask(
                  shaderCallback: (Rect bounds) {
                    return const LinearGradient(
                      colors: [
                        AppPallete.darkGradient1,
                        AppPallete.darkGradient2,
                      ],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ).createShader(
                      Rect.fromLTWH(0, 0, bounds.width, bounds.height),
                    );
                  },
                  child: Text(
                    'Team Alpha',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: 'JakartaSans',
                      fontWeight: FontWeight.w800,
                      fontSize: 32,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),
              // Room Dropdown
              Padding(padding: const EdgeInsets.symmetric(vertical: 50)),
              DropdownButtonFormField<String>(
                value: selectedRoom,
                hint: Text16(
                  text: 'Select Room',
                  color: isDark
                      ? Colors.white.withValues(alpha: 0.85)
                      : Colors.black.withValues(alpha: 0.85),
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
                items: roomNames
                    .map(
                      (room) => DropdownMenuItem(
                        value: room,
                        child: Text16(
                          text: room,
                          color: isDark ? Colors.white : Colors.black,
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    selectedRoom = value;
                  });
                },
                decoration: InputDecoration(
                  filled: false,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(
                      color: AppPallete.borderColor,
                      width: 1,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(
                      color: AppPallete.borderColor,
                      width: 1,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(
                      color: AppPallete.darkGradient1,
                      width: 1.5,
                    ),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
                dropdownColor: isDark ? Colors.grey[900] : Colors.white,
              ),
              const SizedBox(height: 24),
              // Problem Set Dropdown
              DropdownButtonFormField<String>(
                value: selectedProblemSet,
                hint: Text16(
                  text: 'Select Problem Set',
                  color: isDark
                      ? Colors.white.withValues(alpha: 0.85)
                      : Colors.black.withValues(alpha: 0.85),
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
                items: problemSets
                    .map(
                      (ps) => DropdownMenuItem(
                        value: ps,
                        child: Text16(
                          text: ps,
                          color: isDark ? Colors.white : Colors.black,
                        ),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    selectedProblemSet = value;
                  });
                },
                decoration: InputDecoration(
                  filled: false,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(
                      color: AppPallete.borderColor,
                      width: 1,
                    ),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(
                      color: AppPallete.borderColor,
                      width: 1,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(
                      color: AppPallete.darkGradient1,
                      width: 1.5,
                    ),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
                dropdownColor: isDark ? Colors.grey[900] : Colors.white,
              ),
              const Spacer(),
              Button(
                text: 'Call a Mentor',
                onPressed: (selectedRoom != null && selectedProblemSet != null)
                    ? () async {
                        await viewModel.callMentor(
                          selectedRoom!,
                          selectedProblemSet!,
                        );
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Request sent!')),
                        );
                      }
                    : null,
                borderRadius: 12,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
