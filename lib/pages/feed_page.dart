import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:material_ui/material_ui.dart';
import '../models/post_model.dart';
import '../services/feed_service.dart';
import 'add_post_page.dart';
import 'feed_detail_page.dart';
import 'login_page.dart';

class FeedPage extends StatefulWidget {
  const FeedPage({super.key});

  @override
  State<FeedPage> createState() => _FeedPageState();
}

class _FeedPageState extends State<FeedPage> {
  final _service = FeedService();
  List<PostFeed> _posts = [];
  bool _loading = true;
  bool _isGridMode = false;

  @override
  void initState() {
    super.initState();
    _loadTimeline();
  }

  void _loadTimeline() {
    setState(() {
      _posts = _service.fetchFollowingTimeLine();
      _loading = false;
    });
  }

  Future<void> _openDetail(PostFeed post) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => FeedDetailPage(post: post)),
    );
    if (mounted) {
      _loadTimeline();
    }
  }

  Future<void> _openAddPost() async {
    final added = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => const AddPostPage()),
    );
    if (added == true && mounted) {
      _loadTimeline();
    }
  }

  @override
  Widget build(BuildContext context) {
    final displayedPosts = _isGridMode
        ? _posts.where((p) => p.imageUrls.isNotEmpty).toList()
        : _posts;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Feed'),
        actions: [
          IconButton(
            tooltip: _isGridMode ? 'Tampilan List' : 'Tampilan Galeri',
            icon: Icon(_isGridMode ? Icons.view_list : Icons.grid_view),
            onPressed: () => setState(() => _isGridMode = !_isGridMode),
          ),
          IconButton(
            tooltip: 'Keluar',
            icon: const Icon(Icons.logout),
            onPressed: () {
              _service.logout();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddPost,
        tooltip: 'Tambah Post',
        child: const Icon(Icons.add),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: () async => _loadTimeline(),
              child: _isGridMode
                  ? _buildGridView(displayedPosts)
                  : _buildListView(displayedPosts),
            ),
    );
  }

  Widget _buildListView(List<PostFeed> posts) {
    if (posts.isEmpty) {
      return const Center(child: Text('Belum ada post.'));
    }
    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => _openDetail(post),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          post.authorName,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '@${post.handle}',
                        style: Theme.of(context).textTheme.bodySmall,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                  if (post.title.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(
                      post.title,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
                    ),
                  ],
                  if (post.text.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(post.text, maxLines: 3, overflow: TextOverflow.ellipsis),
                  ],
                  if (post.imageUrls.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: _buildPostImage(post.imageUrls.first, cacheWidth: 800),
                    ),
                    if (post.imageUrls.length > 1)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          '+${post.imageUrls.length - 1} other images',
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                      ),
                  ],
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(
                        post.isLiked ? Icons.favorite : Icons.favorite_border,
                        size: 16,
                        color: post.isLiked ? Colors.red : Colors.grey,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        '${post.likeCount}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildGridView(List<PostFeed> posts) {
    if (posts.isEmpty) {
      return const Center(child: Text('Tidak ada post dengan gambar.'));
    }
    return GridView.builder(
      padding: const EdgeInsets.all(8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return GestureDetector(
          onTap: () => _openDetail(post),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: _buildPostImage(post.imageUrls.first, cacheWidth: 500),
          ),
        );
      },
    );
  }

  Widget _buildPostImage(String path, {int? cacheWidth}) {
    if (path.startsWith('assets/')) {
      return Image.asset(path, fit: BoxFit.cover, cacheWidth: cacheWidth);
    }
    if (kIsWeb) {
      return Image.network(path, fit: BoxFit.cover);
    }
    return Image.file(File(path), fit: BoxFit.cover, cacheWidth: cacheWidth);
  }
}
