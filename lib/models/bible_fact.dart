class BibleFact {
  final String id;
  final String heading;
  final String bookChapterVerse;
  final String shortDescription;
  final String fullContent;
  final String category;
  final String imageAsset;
  bool isFavorite;

  BibleFact({
    required this.id,
    required this.heading,
    required this.bookChapterVerse,
    required this.shortDescription,
    required this.fullContent,
    required this.category,
    required this.imageAsset,
    this.isFavorite = false,
  });
}
