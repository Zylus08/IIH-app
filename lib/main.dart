import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:india_israel_hack_app/features/map/view/pages/map_page.dart';
import 'package:india_israel_hack_app/features/problems/viewmodel/problem_statements_viewmodel.dart';
import 'package:provider/provider.dart';
import 'package:india_israel_hack_app/core/theme/theme.dart';
import 'package:india_israel_hack_app/core/navigation/viewmodel/drawer_viewmodel.dart';
import 'package:india_israel_hack_app/features/home/viewmodel/countdown_viewmodel.dart';
import 'package:india_israel_hack_app/features/home/view/pages/home_page.dart';
import 'package:india_israel_hack_app/features/problems/view/pages/problem_statements_page.dart';
import 'package:india_israel_hack_app/features/schedule/view/pages/schedule_page.dart';
import 'package:india_israel_hack_app/features/notifications/view/pages/notifications_page.dart';
import 'package:india_israel_hack_app/features/profile/view/pages/profile_page.dart';
import 'package:india_israel_hack_app/core/theme/theme_notifier.dart';
import 'firebase_options.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:india_israel_hack_app/features/landing/view/pages/landing_page.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'dart:async';
import 'package:onesignal_flutter/onesignal_flutter.dart';
import 'package:india_israel_hack_app/features/notifications/viewmodel/notifications_viewmodel.dart';
import 'package:india_israel_hack_app/features/call_mentor/viewmodel/call_mentor_viewmodel.dart';
import 'package:india_israel_hack_app/core/services/auth_service.dart';

final ThemeNotifier themeNotifier = ThemeNotifier();

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.active) {
          final user = snapshot.data;
          if (user == null) {
            // Not signed in: show LandingPage (custom UI)
            return const LandingPage();
          } else {
            // Signed in: show HomePage
            return const HomePage();
          }
        }
        // Show loading indicator while waiting for auth state
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      },
    );
  }
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  bool firebaseInitialized = false;

  try {
    // Initialize Firebase with error handling
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    firebaseInitialized = true;

    // Initialize Remote Config only if Firebase is initialized
    final remoteConfig = FirebaseRemoteConfig.instance;
    await remoteConfig.setConfigSettings(
      RemoteConfigSettings(
        fetchTimeout: const Duration(minutes: 1),
        minimumFetchInterval: const Duration(hours: 1),
      ),
    );

    // Set default values
    await remoteConfig.setDefaults(const {
      'openrouter_api_key': '', // (default is now empty for security)
    });

    // Fetch and activate config
    await remoteConfig.fetchAndActivate();

    // Initialize Google Sign In with proper configuration for persistence
    await GoogleSignIn.instance.initialize(
      serverClientId:
          '187577477694-btchck52eq8gr6blnsbv165ccc4cjgda.apps.googleusercontent.com',
    );

    // Initialize OneSignal
    OneSignal.initialize('be3c3ff6-3e14-40bf-a99d-fb50c424b374');
    await OneSignal.Notifications.requestPermission(true);
    // Save playerId to Firestore under the user's document

    OneSignal.Notifications.addForegroundWillDisplayListener((event) {
      // Filter out mentor request notifications
      final title = event.notification.title ?? '';
      if (title.contains('New Mentor Request')) {
        // Prevent mentor request notifications from being displayed
        event.preventDefault();
      }
    });
    OneSignal.Notifications.addClickListener((event) {
      // Filter out mentor request notifications from click handling
      final title = event.notification.title ?? '';
      if (title.contains('New Mentor Request')) {
        // Don't handle clicks on mentor request notifications
        return;
      }
      // Handle other notification clicks here if needed
    });

    // await uploadScheduleToFirestore(); Uncomment to upload schedule
    // await ProblemStatementsViewModel().uploadToFirebase(); Uncomment to upload problem statements
  } catch (e) {
    SnackBar(
      content: Text('Error initializing Firebase: $e'),
      duration: const Duration(seconds: 3),
    );
    firebaseInitialized = false;
    // You can still run the app without Firebase features
    // or show an error screen
  }

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CountdownViewModel()),
      ],
      child: MyApp(firebaseInitialized: firebaseInitialized),
    ),
  );
}

class MyApp extends StatelessWidget {
  final bool firebaseInitialized;

  const MyApp({super.key, this.firebaseInitialized = false});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (context, currentMode, _) {
        return MultiProvider(
          providers: [
            ChangeNotifierProvider(create: (_) => AuthService()),
            ChangeNotifierProvider(create: (_) => DrawerViewModel()),
            ChangeNotifierProvider(create: (_) => CountdownViewModel()),
            ChangeNotifierProvider(create: (_) => ProblemStatementsViewModel()),
            ChangeNotifierProvider(create: (_) => NotificationViewModel()),
            ChangeNotifierProxyProvider<AuthService, CallMentorViewModel>(
              create: (_) => CallMentorViewModel(),
              update: (_, authService, viewModel) {
                viewModel ??= CallMentorViewModel();
                viewModel.setAuthService(authService);
                return viewModel;
              },
            ),
          ],
          child: MaterialApp(
            title: 'India-Israel Hackathon',
            debugShowCheckedModeBanner: false,
            theme: LightAppTheme.lightThemeMode,
            darkTheme: DarkAppTheme.darkThemeMode,
            themeMode: currentMode,
            home: firebaseInitialized ? const AuthGate() : const LandingPage(),
            routes: {
              '/landing': (context) => const LandingPage(),
              '/home': (context) => const HomePage(),
              '/problems': (context) => const ProblemStatementsPage(),
              '/schedule': (context) => const ScheduleScreen(),
              '/map': (context) => const MapPage(),
              '/profile': (context) => const ProfilePage(),
              '/notifications': (context) => const NotificationsPage(),
            },
          ),
        );
      },
    );
  }
}
