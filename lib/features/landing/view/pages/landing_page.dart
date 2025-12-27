import 'package:flutter/material.dart';
import 'package:india_israel_hack_app/core/widgets/text_16.dart';
import 'package:india_israel_hack_app/core/widgets/button.dart';
import 'package:india_israel_hack_app/core/theme/app_pallete.dart';
import 'package:india_israel_hack_app/core/services/auth_service.dart';
import 'package:provider/provider.dart';

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? AppPallete.bgDark : AppPallete.bgLight,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Title with gradient and max width
                LayoutBuilder(
                  builder: (context, constraints) {
                    final maxWidth = constraints.maxWidth * 0.7;
                    return Container(
                      width: maxWidth,
                      alignment: Alignment.center,
                      child: ShaderMask(
                        shaderCallback: (Rect bounds) {
                          return LinearGradient(
                            colors: [
                              AppPallete.darkGradient1,
                              AppPallete.darkGradient2,
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ).createShader(bounds);
                        },
                        blendMode: BlendMode.srcIn,
                        child: Text16(
                          text: 'Welcome to the Israeli–Indian Hackathon 2025',
                          fontSize: 28,
                          fontWeight: FontWeight.w700,
                          color:
                              Colors.white, // Color is overridden by ShaderMask
                          textAlign: TextAlign.center,
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 24),
                // Subtitle
                Align(
                  alignment: Alignment.center,
                  child: Text16(
                    text:
                        'Join the hackathon and build something amazing with other developers from Israel and India.',
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    color: isDark ? AppPallete.textDark : AppPallete.textLight,
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 40),
                // Sign in with Google Button
                Button(
                  text: 'Sign in with Google',
                  borderRadius: 100,
                  fontWeight: FontWeight.w800,
                  borderWidth: 3.0,
                  onPressed: () async {
                    try {
                      final authService = Provider.of<AuthService>(
                        context,
                        listen: false,
                      );
                      final userCredential = await authService
                          .signInWithGoogle();

                      if (userCredential != null && context.mounted) {
                        Navigator.of(context).pushReplacementNamed('/home');
                      }
                    } catch (e) {
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Google Sign-In failed: $e')),
                        );
                      }
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
