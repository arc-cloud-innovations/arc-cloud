import 'package:flutter/foundation.dart';
import '../repositories/data_repository.dart';

class HomeViewModel extends ChangeNotifier {
  final DataRepository _repository = DataRepository();

  String _title = 'Welcome to Arc Cloud!';
  bool _isLoading = false;

  String get title => _title;
  bool get isLoading => _isLoading;

  Future<void> fetchTitle() async {
    _isLoading = true;
    notifyListeners();

    try {
      final data = await _repository.fetchData();
      _title = data;
    } catch (e) {
      _title = 'Error loading data';
    }

    _isLoading = false;
    notifyListeners();
  }
}