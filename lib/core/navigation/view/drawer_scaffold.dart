import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:india_israel_hack_app/core/navigation/view/custom_drawer.dart';

class DrawerScaffold extends StatefulWidget {
  final Widget body;
  final PreferredSizeWidget? appBar;

  const DrawerScaffold({
    super.key,
    required this.body,
    this.appBar,
  });

  @override
  State<DrawerScaffold> createState() => _DrawerScaffoldState();
}

class _DrawerScaffoldState extends State<DrawerScaffold>
    with SingleTickerProviderStateMixin {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  bool _isDrawerOpen = false;
  late AnimationController _animationController;
  late Animation<double> _blurAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _blurAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          key: _scaffoldKey,
          drawer: const CustomDrawer(),
          onDrawerChanged: (isOpen) {
            setState(() {
              _isDrawerOpen = isOpen;
            });
            if (isOpen) {
              _animationController.forward();
            } else {
              _animationController.reverse();
            }
          },
          body: Stack(
            children: [
              Column(
                children: [
                  if (widget.appBar != null) widget.appBar!,
                  Expanded(
                    child: widget.body,
                  ),
                ],
              ),
              AnimatedBuilder(
                animation: _blurAnimation,
                builder: (context, child) {
                  return Positioned.fill(
                    child: IgnorePointer(
                      ignoring: !_isDrawerOpen,
                      child: BackdropFilter(
                        filter: ImageFilter.blur(
                          sigmaX: 6.0 * _blurAnimation.value,
                          sigmaY: 6.0 * _blurAnimation.value,
                        ),
                        child: Container(
                          color: Colors.black.withValues(alpha: _blurAnimation.value * 0.2),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
