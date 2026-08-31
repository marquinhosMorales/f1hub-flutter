import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/wikipedia_summary.dart';

/// Fetches biography/image summaries from the Wikipedia REST API.
/// Failures are swallowed (return null) since the biography is an
/// optional enrichment, not a required piece of a detail screen.
class WikipediaApiService {
  static const String _baseUrl = 'https://en.wikipedia.org/api/rest_v1/page/summary';

  final http.Client _client;

  WikipediaApiService({http.Client? client}) : _client = client ?? http.Client();

  /// Extracts the article title from a Wikipedia URL, e.g.
  /// "https://en.wikipedia.org/wiki/Max_Verstappen" -> "Max_Verstappen".
  static String? extractTitle(String? url) {
    if (url == null || url.isEmpty) return null;
    try {
      final decoded = Uri.decodeFull(url);
      final segments = decoded.split('/').where((s) => s.isNotEmpty).toList();
      if (segments.isEmpty) return null;
      return segments.last;
    } catch (_) {
      return null;
    }
  }

  Future<WikipediaSummary?> fetchSummary(String? wikiUrl) async {
    final title = extractTitle(wikiUrl);
    if (title == null) return null;
    try {
      final response = await _client.get(Uri.parse('$_baseUrl/$title'));
      if (response.statusCode != 200) return null;
      return WikipediaSummary.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }
}
