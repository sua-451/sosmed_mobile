import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:material_ui/material_ui.dart';
import '../models/post_model.dart';
import '../services/feed_service.dart';

class FeedDetailPage extends StatefulWidget {
  final PostFeed post;

  const FeedDetailPage({super.key, required this.post});

  @override
  State<FeedDetailPage> createState() => _FeedDetailPageState();
}

class _FeedDetailPageState extends State<FeedDetailPage> {
  final _service = FeedService();

  void _handleToggleLike() {
    setState(() {
      _service.toggleLike(widget.post.id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final post = widget.post;

    return Scaffold(
      appBar: AppBar(title: const Text('Detail')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            post.authorName,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
          ),
          Text('@${post.handle}', style: Theme.of(context).textTheme.bodySmall),
          const Divider(height: 24),
          if (post.title.isNotEmpty) ...[
            Text(
              post.title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
          ],
          if (post.text.isNotEmpty) ...[
            Text(post.text, style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: 16),
          ],
          ...post.imageUrls.map(
            (url) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: _buildDetailImage(url),
              ),
            ),
          ),
          const Divider(height: 24),
          Row(
            children: [
              FilledButton.tonalIcon(
                onPressed: _handleToggleLike,
                icon: Icon(
                  post.isLiked ? Icons.favorite : Icons.favorite_border,
                  color: post.isLiked ? Colors.red : null,
                ),
                label: Text(
                  post.isLiked ? 'Liked (${post.likeCount})' : 'Like (${post.likeCount})',
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailImage(String path) {
    Widget errorBuilder(BuildContext context, Object error, StackTrace? stackTrace) {
      return const SizedBox(
        height: 120,
        child: Center(child: Icon(Icons.broken_image, size: 40)),
      );
    }

    if (path.startsWith('assets/')) {
      return Image.asset(path, fit: BoxFit.contain, errorBuilder: errorBuilder);
    }
    if (kIsWeb) {
      return Image.network(path, fit: BoxFit.contain, errorBuilder: errorBuilder);
    }
    return Image.file(File(path), fit: BoxFit.contain, errorBuilder: errorBuilder);
  }
}
