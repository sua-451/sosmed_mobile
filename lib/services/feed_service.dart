import '../models/post_model.dart';

class FeedService {
  static bool _isLoggedIn = false;
  static String _currentUsername = 'user';

  static final List<PostFeed> _posts = [
    PostFeed(
      id: '1',
      authorName: 'UPEO Pilot',
      handle: 'electrosphere.local',
      title: 'Rena Hirose is not in the mood',
      text: 'Ran into Rena during the Ace Combat 3 mission briefing and she already looked annoyed. Better take off before getting yelled at in the Electrosphere.',
      imageUrls: ['assets/images/ac3.png'],
      likeCount: 24,
    ),
    PostFeed(
      id: '2',
      authorName: 'New Eridu Fanclub',
      handle: 'astrayao.local',
      title: 'Astra Yao looking gorgeous as always!',
      text: 'Astra Yao in ZZZ is unreal. Time to save every single Polychrome for her banner!',
      imageUrls: ['assets/images/astra.png'],
      likeCount: 89,
    ),
    PostFeed(
      id: '3',
      authorName: 'True Flat Earth Society 999',
      handle: 'hidden.truth.local',
      title: 'OPEN YOUR EYES!!',
      text: 'The Earth is flat bro, the ocean doesn\'t even spill!! Join our VIP inner circle today for only \$50 to get your official anti-gravity certificate and edge-of-the-world map!!',
      imageUrls: ['assets/images/flat.jpeg'],
      likeCount: 2,
    ),
    PostFeed(
      id: '4',
      authorName: 'Ex-VP Gaming',
      handle: 'gibran.gg.local',
      title: 'Early Retirement, Time to Push Rank',
      text: 'After officially stepping down as vice president, finally have enough free time to squad up and clear the gaming backlog.',
      imageUrls: ['assets/images/gibran.webp'],
      likeCount: 45,
    ),
  ];

  bool login(String identifier, String appPassword) {
    _currentUsername = identifier.trim().isEmpty ? 'user' : identifier.trim();
    _isLoggedIn = true;
    return true;
  }

  bool isLoggedIn() => _isLoggedIn;

  void logout() {
    _isLoggedIn = false;
    _currentUsername = 'user';
  }

  List<PostFeed> fetchFollowingTimeLine() {
    return List<PostFeed>.from(_posts);
  }

  void addPost({
    required String title,
    required String text,
    String? imageUrl,
  }) {
    final trimmedTitle = title.trim();
    final trimmedText = text.trim();
    final trimmedImage = imageUrl?.trim() ?? '';
    if (trimmedTitle.isEmpty && trimmedText.isEmpty && trimmedImage.isEmpty) return;

    final handle = _currentUsername.endsWith('.local')
        ? _currentUsername
        : '$_currentUsername.local';

    _posts.insert(
      0,
      PostFeed(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        authorName: _currentUsername,
        handle: handle,
        title: trimmedTitle,
        text: trimmedText,
        imageUrls: trimmedImage.isNotEmpty ? [trimmedImage] : const [],
        likeCount: 0,
        isLiked: false,
      ),
    );
  }

  void toggleLike(String id) {
    final index = _posts.indexWhere((p) => p.id == id);
    if (index == -1) return;
    final post = _posts[index];
    post.isLiked = !post.isLiked;
    post.likeCount += post.isLiked ? 1 : -1;
  }
}
