import 'dart:async';
import 'package:flutter/material.dart';
import 'package:india_israel_hack_app/features/home/model/countdown_data.dart';
import 'package:india_israel_hack_app/features/home/model/countdown_model.dart';
import 'package:india_israel_hack_app/features/home/services/countdown_service.dart';

class CountdownViewModel extends ChangeNotifier {
  final CountdownService _countdownService = CountdownService();
  CountdownData? _countdownData;
  Timer? _timer;
  CountdownModel _countdownModel = CountdownModel(
    days: 0,
    hours: 0,
    minutes: 0,
    seconds: 0,
    isExpired: false,
  );

  CountdownData? get countdownData => _countdownData;
  CountdownModel get countdownModel => _countdownModel;

  CountdownViewModel() {
    _fetchCountdownData();
  }

  Future<void> _fetchCountdownData() async {
    try {
      _countdownData = await _countdownService.getCountdownData();
      _startTimer();
      notifyListeners();
    } catch (e) {
      // Handle error
    }
  }

  void _startTimer() {
    if (_countdownData == null) return;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      final now = DateTime.now();
      final difference = _countdownData!.countdownToTarget.difference(now);

      if (difference.isNegative) {
        _countdownModel = CountdownModel(days: 0, hours: 0, minutes: 0, seconds: 0, isExpired: true);
        _timer?.cancel();
      } else {
        _countdownModel = CountdownModel(
          days: difference.inDays,
          hours: difference.inHours % 24,
          minutes: difference.inMinutes % 60,
          seconds: difference.inSeconds % 60,
          isExpired: false,
        );
      }
      notifyListeners();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
} 