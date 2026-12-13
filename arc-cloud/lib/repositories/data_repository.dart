import '../services/api_service.dart';

class DataRepository {
  final ApiService _apiService = ApiService();

  Future<String> fetchData() async {
    // In a real app you might add caching, error handling, etc.
    return await _apiService.getData();
  }
}