import 'package:flutter/material.dart';
import '../model/mentor_request.dart';
import '../services/mentor_request_service.dart';
import 'package:india_israel_hack_app/core/services/auth_service.dart';

class CallMentorViewModel extends ChangeNotifier {
  final MentorRequestService _service = MentorRequestService();
  AuthService? _authService;

  void setAuthService(AuthService authService) {
    _authService = authService;
  }

  Future<void> callMentor(String room, String problemSet) async {
    if (_authService == null || !_authService!.isSignedIn) {
      throw Exception('User not logged in');
    }
    
    final user = _authService!.currentUser;
    if (user == null) throw Exception('User not logged in');
    
    final request = MentorRequest(
      id: '',
      userId: user.uid,
      userName: user.displayName ?? 'Unknown',
      room: room,
      problemSet: problemSet,
      status: 'pending',
      resolvedBy: null,
      timestamp: DateTime.now(),
    );
    await _service.createRequest(request);
  }

  Future<void> refreshRequests() async {
    // Since this is the user-facing app and requests are managed in the admin app,
    // this method doesn't need to fetch data. It just provides a way to refresh
    // the UI state and notify listeners if needed.
    
    // Simulate a refresh operation with a small delay
    await Future.delayed(const Duration(milliseconds: 500));
    
    // Notify listeners to update the UI if there are any cached states
    notifyListeners();
  }
}
