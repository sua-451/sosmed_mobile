class PostFeed {
  final String id;
  final String authorName;
  final String handle;
  final String title;
  final String text;
  final List<String> imageUrls;
  bool isLiked;
  int likeCount;

  PostFeed({
    required this.id,
    required this.authorName,
    required this.handle,
    this.title = '',
    required this.text,
    this.imageUrls = const [],
    this.isLiked = false,
    this.likeCount = 0,
  });
}
