import 'package:flutter/material.dart';
import 'package:india_israel_hack_app/core/navigation/view/drawer_scaffold.dart';
import 'package:india_israel_hack_app/core/widgets/button.dart';
import 'package:india_israel_hack_app/features/home/view/widgets/countdown_widget.dart';
import 'package:india_israel_hack_app/features/call_mentor/view/pages/call_mentor_page.dart';
import 'package:india_israel_hack_app/features/chatbot/view/pages/chatbot_page.dart';
import 'package:india_israel_hack_app/features/home/viewmodel/countdown_viewmodel.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return DrawerScaffold(
      appBar: AppBar(
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, size: 36,),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined, size: 36,),
            onPressed: () {
              Navigator.pushNamed(context, '/notifications');
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.85,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    'Israeli-Indian Hackathon 2025',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontSize: 100,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'JakartaSans',
                    ),
                  ),
                ),
              ),
              SizedBox(height: 12),
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.85,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    'Get Ready to Innovate',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontSize: 100,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'JakartaSans',
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: MediaQuery.of(context).size.width * 0.9,
                child: Text(
                  '''Join us for an exciting journey of collaboration and innovation.''',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    fontFamily: 'JakartaSans',
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Consumer<CountdownViewModel>(
                builder: (context, countdownViewModel, child) {
                  return Text(
                    countdownViewModel.countdownData?.text ?? '',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'JakartaSans',
                        ),
                  );
                },
              ),
              const SizedBox(height: 8),
              const CountdownWidget(),
              const SizedBox(height: 57),
              Button(text: 'Call a Mentor', onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const CallMentorPage()),
                );
              }, borderRadius: 12),
              Button(text: 'Ask the Bot', onPressed: () {
               Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const ChatBotPage()),
                );
              }, borderRadius: 12),
            ],
          ),
        ),
      ),
    );
  }
}
