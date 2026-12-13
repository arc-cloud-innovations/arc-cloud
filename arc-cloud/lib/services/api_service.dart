import 'dart:async';

class ApiService {
  // Simulated network latency.
  Future<String> getWelcomeMessage() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return 'Welcome to Arc Cloud!';
  }
}