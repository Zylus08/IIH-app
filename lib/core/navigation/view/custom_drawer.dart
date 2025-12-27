import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:india_israel_hack_app/core/theme/app_pallete.dart';
import 'package:india_israel_hack_app/core/navigation/viewmodel/drawer_viewmodel.dart';
import 'package:india_israel_hack_app/core/services/auth_service.dart';

class CustomDrawer extends StatelessWidget {
  final void Function(int)? onMenuTap;
  const CustomDrawer({super.key, this.onMenuTap});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final gradient1 = isDark ? AppPallete.darkGradient1 : AppPallete.lightGradient1;
    final gradient2 = isDark ? AppPallete.darkGradient2 : AppPallete.lightGradient2;
    final drawerVM = Provider.of<DrawerViewModel>(context);
    final authService = Provider.of<AuthService>(context);
    
    // Connect auth service to drawer viewmodel
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!drawerVM.hasAuthService) {
        drawerVM.setAuthService(authService);
      }
    });
    return FractionallySizedBox(
      widthFactor: 0.75,
      child: Drawer(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 32),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Text(
                  drawerVM.userName,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'JakartaSans',
                  ),
                ),
              ),
              const SizedBox(height: 32),
              ...List.generate(drawerVM.menuItems.length, (index) {
                final item = drawerVM.menuItems[index];
                final selected = drawerVM.selectedIndex == index;
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                    vertical: 6,
                  ),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      drawerVM.selectIndex(index);
                      if (onMenuTap != null) onMenuTap!(index);
                      Navigator.of(context).pop();
                      Navigator.pushNamedAndRemoveUntil(
                        context,
                        item.route,
                        (route) => false,
                      );
                    },
                    child: Container(
                      decoration: selected
                          ? BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  gradient1,
                                  gradient2,
                                ],
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                              ),
                              borderRadius: BorderRadius.circular(12),
                            )
                          : null,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 12,
                      ),
                      child: Row(
                        children: [
                          Icon(item.icon, size: 24),
                          const SizedBox(width: 18),
                          Text(
                            item.label,
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: 'JakartaSans',
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(left: 24.0, bottom: 16.0),
                child: Text(
                  'Made with 💙 by MLSC',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 12,
                    fontFamily: 'JakartaSans',
                    color: AppPallete.textLightChat,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
