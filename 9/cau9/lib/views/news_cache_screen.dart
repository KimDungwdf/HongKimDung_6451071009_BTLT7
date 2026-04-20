import 'package:flutter/material.dart';
import '../common/widgets/student_info.dart';
import '../controllers/news_controller.dart';
import '../data/models/news_model.dart';

class NewsCacheScreen extends StatefulWidget {
  const NewsCacheScreen({super.key});

  @override
  State<NewsCacheScreen> createState() => _NewsCacheScreenState();
}

class _NewsCacheScreenState extends State<NewsCacheScreen> {
  final NewsController _controller = NewsController();
  late Future<List<NewsModel>> _futureNews;

  @override
  void initState() {
    super.initState();
    _futureNews = _controller.getNews(forceRefresh: false);
  }

  void _forceRefreshAPI() {
    setState(() {
      _futureNews = _controller.getNews(forceRefresh: true);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Đang tải lại từ Server...'), duration: Duration(seconds: 1)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('News (Cache Optimized)'),
        backgroundColor: Colors.teal,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _forceRefreshAPI,
          )
        ],
      ),
      body: Column(
        children: [
          const StudentInfo(),
          Expanded(
            child: FutureBuilder<List<NewsModel>>(
              future: _futureNews,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text('${snapshot.error}'));
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('Không có dữ liệu.'));
                }

                final newsList = snapshot.data!;
                return ListView.builder(
                  itemCount: newsList.length,
                  itemBuilder: (context, index) {
                    final news = newsList[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      child: ListTile(
                        leading: const Icon(Icons.article, color: Colors.teal),
                        title: Text(news.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                        subtitle: Text(news.body, maxLines: 2, overflow: TextOverflow.ellipsis),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}