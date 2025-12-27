import 'package:flutter/material.dart';
import 'package:india_israel_hack_app/core/services/auth_service.dart';
import 'package:india_israel_hack_app/core/navigation/model/drawer_menu_item.dart';

class DrawerViewModel extends ChangeNotifier {
  int _selectedIndex = 0;
  String _userName = 'Loading...';
  String _userEmail = 'Loading...';
  AuthService? _authService;

  bool get hasAuthService => _authService != null;

  int get selectedIndex => _selectedIndex;
  String get userName => _userName;
  String get userEmail => _userEmail;

  final List<DrawerMenuItem> menuItems = [
    DrawerMenuItem(icon: Icons.home, label: 'Home', route: '/home'),
    DrawerMenuItem(
      icon: Icons.list_alt,
      label: 'Problem Statements',
      route: '/problems',
    ),
    DrawerMenuItem(
      icon: Icons.schedule,
      label: 'Hackathon Schedule',
      route: '/schedule',
    ),
    DrawerMenuItem(icon: Icons.location_on, label: 'Map', route: '/map'),
    DrawerMenuItem(icon: Icons.person, label: 'Profile', route: '/profile'),
  ];

  DrawerViewModel() {
    _loadUser();
  }

  void setAuthService(AuthService authService) {
    _authService = authService;
    _authService!.addListener(_onAuthChanged);
    _loadUser();
  }

  void _onAuthChanged() {
    _loadUser();
  }

  Future<void> _loadUser() async {
    try {
      if (_authService != null && _authService!.isSignedIn) {
        final userInfo = _authService!.getUserInfo();
        _userName = userInfo['name'] ?? userInfo['email'] ?? 'No Name';
        _userEmail = userInfo['email'] ?? 'No Email';
      } else {
        _userName = 'Guest';
        _userEmail = 'Guest Email';
      }
      notifyListeners();
    } catch (e) {
      _userName = 'Guest';
      _userEmail = 'Guest Email';
      notifyListeners();
    }
  }

  void selectIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  void setUserName(String name) {
    _userName = name;
    notifyListeners();
  }

  void setUserEmail(String email) {
    _userEmail = email;
    notifyListeners();
  }
}
