import 'dart:async';

class ApiService {
  // Simulate a network call with a delay.
  Future<String> getData() async {
    await Future.delayed(const Duration(seconds: 2));
    return 'Hello from the Arc Cloud API!';
  }
}