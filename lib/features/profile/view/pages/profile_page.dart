import 'package:flutter/material.dart';
import 'package:india_israel_hack_app/core/navigation/view/drawer_scaffold.dart';
import 'package:india_israel_hack_app/core/navigation/viewmodel/drawer_viewmodel.dart';
import 'package:india_israel_hack_app/core/theme/app_pallete.dart';
import 'package:india_israel_hack_app/core/widgets/text_16.dart';
import 'package:india_israel_hack_app/features/profile/viewmodel/theme_toggle.dart';
import 'package:india_israel_hack_app/core/services/auth_service.dart';
import 'package:provider/provider.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    final drawerVM = Provider.of<DrawerViewModel>(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? AppPallete.textDark : AppPallete.textLight;
    final gradient1 = isDark
        ? AppPallete.darkGradient1
        : AppPallete.lightGradient1;
    final gradient2 = isDark
        ? AppPallete.darkGradient2
        : AppPallete.lightGradient2;

    return DrawerScaffold(
      appBar: AppBar(
        title: Text16(text: 'Profile', color: textColor, fontSize: 20, fontWeight: FontWeight.w700),
        centerTitle: true,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, size: 36),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        actions: [ThemeToggle()],
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              ShaderMask(
                shaderCallback: (Rect bounds) {
                  return LinearGradient(
                    colors: [gradient1, gradient2],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ).createShader(
                    Rect.fromLTWH(0, 0, bounds.width, bounds.height),
                  );
                },
                child: Text16(
                  color: AppPallete.transperant,
                  text: drawerVM.userName,
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text16(color: textColor, text: drawerVM.userEmail),
              const Spacer(),
              ElevatedButton(
                onPressed: () async {
                  final authService = Provider.of<AuthService>(context, listen: false);
                  await authService.signOut();
                  if (context.mounted) {
                    Navigator.of(context).pushNamedAndRemoveUntil('/landing', (route) => false);
                  }
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                    side: BorderSide(
                      color: AppPallete.buttonBorderColor,
                      width: 1.5,
                    ),
                  ),
                ),
                child: Text16(
                  color: textColor,
                  text: "Logout",
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 30),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () async {
                    final confirmed = await showDialog<bool>(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('Delete Account'),
                        content: const Text('Are you sure you want to delete your account? This action cannot be undone.'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(false),
                            child: const Text('Cancel'),
                          ),
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(true),
                            child: const Text('Delete'),
                          ),
                        ],
                      ),
                    );
                    if (confirmed == true) {
                      final authService = Provider.of<AuthService>(context, listen: false);
                      await authService.deleteAccount();
                      if (context.mounted) {
                        Navigator.of(context).pushNamedAndRemoveUntil('/landing', (route) => false);
                      }
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 32,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                      side: BorderSide(
                        color: Colors.red,
                        width: 1.5,
                      ),
                    ),
                    backgroundColor: Colors.red,
                  ),
                  child: Text16(
                    color: Colors.white,
                    text: "Delete Account",
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
