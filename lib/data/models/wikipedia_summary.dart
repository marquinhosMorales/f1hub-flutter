class WikipediaSummary {
  final String? extract;
  final String? thumbnailUrl;
  final String? originalImageUrl;

  WikipediaSummary({this.extract, this.thumbnailUrl, this.originalImageUrl});

  /// Prefers the full-resolution image, falling back to the thumbnail.
  String? get imageUrl => originalImageUrl ?? thumbnailUrl;

  factory WikipediaSummary.fromJson(Map<String, dynamic> json) {
    return WikipediaSummary(
      extract: json['extract'] as String?,
      thumbnailUrl: (json['thumbnail'] as Map<String, dynamic>?)?['source'] as String?,
      originalImageUrl: (json['originalimage'] as Map<String, dynamic>?)?['source'] as String?,
    );
  }
}
