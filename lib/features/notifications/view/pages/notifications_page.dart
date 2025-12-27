import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:india_israel_hack_app/core/widgets/text_16.dart';
import 'package:india_israel_hack_app/features/notifications/view/widgets/notification_tile.dart';
import 'package:india_israel_hack_app/features/notifications/viewmodel/notifications_viewmodel.dart';
import 'package:india_israel_hack_app/core/theme/app_pallete.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage>
    with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _animationController.forward();
    // Load notifications via Provider
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<NotificationViewModel>(
        context,
        listen: false,
      ).loadNotifications();
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : Colors.black;
    final bgColor = isDark ? AppPallete.bgDark : AppPallete.bgLight;
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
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
          text: 'Notifications',
          color: Colors.white,
          fontSize: 22,
          fontWeight: FontWeight.w700,
        ),
        centerTitle: true,
      ),
      body: Consumer<NotificationViewModel>(
        builder: (context, viewModel, _) {
          final notifications = viewModel.notifications;
          return Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: isDark
                    ? [bgColor, bgColor.withValues(alpha: 0.95)]
                    : [bgColor, bgColor.withValues(alpha: 0.98)],
              ),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  // Header section with notification count
                  AnimatedBuilder(
                    animation: _fadeAnimation,
                    builder: (context, child) {
                      return Transform.translate(
                        offset: Offset(0, 20 * (1 - _fadeAnimation.value)),
                        child: Opacity(
                          opacity: _fadeAnimation.value,
                          child: Container(
                            margin: const EdgeInsets.all(16),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 16,
                            ),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: isDark
                                    ? [
                                        AppPallete.darkGradient1.withValues(
                                          alpha: 0.1,
                                        ),
                                        AppPallete.darkGradient2.withValues(
                                          alpha: 0.1,
                                        ),
                                      ]
                                    : [
                                        AppPallete.darkGradient1.withValues(
                                          alpha: 0.05,
                                        ),
                                        AppPallete.darkGradient2.withValues(
                                          alpha: 0.05,
                                        ),
                                      ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: isDark
                                    ? AppPallete.darkGradient1.withValues(
                                        alpha: 0.2,
                                      )
                                    : AppPallete.darkGradient1.withValues(
                                        alpha: 0.1,
                                      ),
                                width: 1,
                              ),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: isDark
                                        ? AppPallete.darkGradient1.withValues(
                                            alpha: 0.2,
                                          )
                                        : AppPallete.darkGradient1.withValues(
                                            alpha: 0.1,
                                          ),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(
                                    Icons.notifications_active,
                                    color: isDark
                                        ? AppPallete.darkGradient2
                                        : AppPallete.darkGradient1,
                                    size: 24,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text16(
                                        text:
                                            '${notifications.length} Notifications',
                                        color: textColor,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      Text16(
                                        text: 'Stay updated with the latest',
                                        color: textColor.withValues(alpha: 0.7),
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                  // Notifications list
                  Expanded(
                    child: notifications.isEmpty
                        ? _buildEmptyState(isDark, textColor)
                        : ListView.builder(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            itemCount: notifications.length,
                            itemBuilder: (context, index) {
                              final notification = notifications[index];
                              return AnimatedBuilder(
                                animation: _fadeAnimation,
                                builder: (context, child) {
                                  return Transform.translate(
                                    offset: Offset(
                                      0,
                                      30 * (1 - _fadeAnimation.value),
                                    ),
                                    child: Opacity(
                                      opacity: _fadeAnimation.value,
                                      child: NotificationTile(
                                        notification: notification,
                                        index: index,
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildEmptyState(bool isDark, Color textColor) {
    return Center(
      child: Text16(
        text: 'No notifications yet.',
        color: textColor.withValues(alpha: 0.7),
        fontSize: 16,
        fontWeight: FontWeight.w400,
      ),
    );
  }
}
