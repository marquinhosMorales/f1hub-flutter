import '../models/wikipedia_summary.dart';
import '../services/wikipedia_api_service.dart';

/// Isolates view models from the Wikipedia API service.
abstract class WikipediaRepository {
  Future<WikipediaSummary?> getSummary(String? wikiUrl);
}

class WikipediaRepositoryImpl implements WikipediaRepository {
  final WikipediaApiService _apiService;

  WikipediaRepositoryImpl({WikipediaApiService? apiService})
      : _apiService = apiService ?? WikipediaApiService();

  @override
  Future<WikipediaSummary?> getSummary(String? wikiUrl) => _apiService.fetchSummary(wikiUrl);
}
