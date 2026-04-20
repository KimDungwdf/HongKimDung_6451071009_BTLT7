import 'package:flutter/material.dart';
import '../common/widgets/student_info.dart';
import '../controllers/post_controller.dart';
import '../data/models/post_model.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  final PostController _controller = PostController();
  final ScrollController _scrollController = ScrollController();

  final List<PostModel> _posts = [];
  int _page = 1;
  final int _limit = 10;
  
  bool _isFirstLoad = true;
  bool _isLoadingMore = false;
  bool _hasNextPage = true;

  @override
  void initState() {
    super.initState();
    _fetchFirstLoad();
    _scrollController.addListener(_loadMore);
  }

  Future<void> _fetchFirstLoad() async {
    try {
      final data = await _controller.getPosts(_page, _limit);
      setState(() {
        _posts.addAll(data);
        _isFirstLoad = false;
      });
    } catch (e) {
      setState(() => _isFirstLoad = false);
    }
  }

  Future<void> _loadMore() async {
    if (_hasNextPage &&
        !_isLoadingMore &&
        _scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 50) {
      setState(() {
        _isLoadingMore = true;
      });

      _page++;

      try {
        final data = await _controller.getPosts(_page, _limit);
        setState(() {
          if (data.isEmpty) {
            _hasNextPage = false;
          } else {
            _posts.addAll(data);
          }
          _isLoadingMore = false;
        });
      } catch (e) {
        setState(() => _isLoadingMore = false);
      }
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_loadMore);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Social Feed (Pagination)'),
        backgroundColor: Colors.blueGrey,
      ),
      body: Column(
        children: [
          const StudentInfo(),
          Expanded(
            child: _isFirstLoad
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
                    controller: _scrollController,
                    itemCount: _posts.length + (_hasNextPage ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index == _posts.length) {
                        return const Padding(
                          padding: EdgeInsets.symmetric(vertical: 20),
                          child: Center(child: CircularProgressIndicator()),
                        );
                      }

                      final post = _posts[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                        child: ListTile(
                          leading: CircleAvatar(
                            backgroundColor: Colors.blueGrey,
                            child: Text(post.id.toString(), style: const TextStyle(color: Colors.white)),
                          ),
                          title: Text(post.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Text(post.body, maxLines: 2, overflow: TextOverflow.ellipsis),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}