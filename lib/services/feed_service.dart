import '../models/post_model.dart';

class FeedService {
  static bool _isLoggedIn = false;
  static String _currentUsername = 'user';

  static final List<PostFeed> _posts = [
    PostFeed(
      id: '1',
      authorName: 'Alice',
      handle: 'alice.local',
      text: 'Selamat datang di aplikasi Quiet versi offline! Semua data sekarang berasal dari seeder lokal.',
      createdAt: DateTime.now().subtract(const Duration(minutes: 15)),
      likeCount: 5,
    ),
    PostFeed(
      id: '2',
      authorName: 'Budi Santoso',
      handle: 'budi.local',
      text: 'Hari ini cuaca cerah sekali, cocok untuk ngopi sambil ngoding Flutter.',
      createdAt: DateTime.now().subtract(const Duration(hours: 1)),
      likeCount: 12,
    ),
    PostFeed(
      id: '3',
      authorName: 'Citra',
      handle: 'citra.local',
      text: 'Tips produktif: bagi tugas besar menjadi langkah-langkah kecil agar lebih mudah diselesaikan.',
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
      likeCount: 8,
    ),
    PostFeed(
      id: '4',
      authorName: 'Dimas Pratama',
      handle: 'dimas.local',
      text: 'Baru selesai baca buku tentang arsitektur perangkat lunak. Sangat direkomendasikan!',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      likeCount: 3,
    ),
    // TEMPLATE DATA AWAL DENGAN GAMBAR (isi sendiri sesuai kebutuhan):
    // PostFeed(
    //   id: '5',
    //   authorName: 'Nama Penulis',
    //   handle: 'username.local',
    //   title: 'Judul Postingan',
    //   text: 'Isi teks postingan di sini...',
    //   createdAt: DateTime.now().subtract(const Duration(days: 2)),
    //   imageUrls: ['assets/images/nama_gambar.jpg'],
    //   likeCount: 0,
    //   isLiked: false,
    // ),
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
    final sorted = List<PostFeed>.from(_posts);
    sorted.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return sorted;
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
        createdAt: DateTime.now(),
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
