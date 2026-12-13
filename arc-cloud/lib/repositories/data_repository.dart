import '../services/api_service.dart';

class DataRepository {
  final ApiService _apiService = ApiService();

  Future<String> fetchWelcomeMessage() async {
    // Simulate a network call via the service.
    return await _apiService.getWelcomeMessage();
  }
}