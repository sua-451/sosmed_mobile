class PostFeed {
  final String id;
  final String authorName;
  final String handle;
  final String title;
  final String text;
  final DateTime createdAt;
  final List<String> imageUrls;
  bool isLiked;
  int likeCount;

  PostFeed({
    required this.id,
    required this.authorName,
    required this.handle,
    this.title = '',
    required this.text,
    required this.createdAt,
    this.imageUrls = const [],
    this.isLiked = false,
    this.likeCount = 0,
  });
}
