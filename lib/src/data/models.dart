/// Plain models for the demo. No JSON, no state management — the point of this
/// project is layout behaviour.
class Book {
  const Book({
    required this.title,
    required this.price,
    required this.coverUrl,
    required this.category,
  });

  final String title;
  final double price;
  final String coverUrl;

  /// Matches one of [bookCategories] (excluding the leading "All" tab).
  final String category;
}
