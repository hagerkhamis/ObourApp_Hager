import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

final splashProvider = StateNotifierProvider<SplashController, bool>((ref) {
  return SplashController();
});

class SplashController extends StateNotifier<bool> {
  SplashController() : super(false) {
    _startTimer();
  }

  void _startTimer() {
    Timer(const Duration(seconds: 3), () {
      state = true; 
    });
  }
}
