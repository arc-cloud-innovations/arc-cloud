import 'package:flutter/foundation.dart';

import '../repositories/data_repository.dart';

class HomeViewModel extends ChangeNotifier {
  final DataRepository _repository = DataRepository();

  int _counter = 0;
  int get counter => _counter;

  HomeViewModel() {
    // Example of using the repository; not required for the counter.
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    final data = await _repository.fetchWelcomeMessage();
    // In a real app you might store this data; here we just print it.
    if (kDebugMode) {
      print('Welcome message: $data');
    }
  }

  void increment() {
    _counter++;
    notifyListeners();
  }
}