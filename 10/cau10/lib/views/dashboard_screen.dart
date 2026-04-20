import 'package:flutter/material.dart';
import '../common/widgets/student_info.dart';
import '../controllers/dashboard_controller.dart';
import '../data/models/dashboard_data.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final DashboardController _controller = DashboardController();
  late Future<DashboardData> _futureData;

  @override
  void initState() {
    super.initState();
    _futureData = _controller.getDashboard();
  }

  Widget _buildSectionHeader(String title, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 8),
          Text(title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tổng hợp Dashboard'),
        backgroundColor: Colors.blueGrey,
      ),
      body: FutureBuilder<DashboardData>(
        future: _futureData,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Lỗi: ${snapshot.error}'));
          } else if (!snapshot.hasData) {
            return const Center(child: Text('Không có dữ liệu'));
          }

          final data = snapshot.data!;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const StudentInfo(),
                
                _buildSectionHeader('Người dùng mới', Icons.people, Colors.blue),
                ...data.users.map((u) => Card(
                  child: ListTile(
                    leading: const CircleAvatar(child: Icon(Icons.person)),
                    title: Text(u.name),
                  ),
                )),

                const Divider(height: 30),

                _buildSectionHeader('Bài viết gần đây', Icons.article, Colors.green),
                ...data.posts.map((p) => Card(
                  child: ListTile(
                    leading: const Icon(Icons.feed, color: Colors.green),
                    title: Text(p.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                  ),
                )),

                const Divider(height: 30),

                _buildSectionHeader('Sản phẩm nổi bật', Icons.shopping_bag, Colors.orange),
                ...data.products.map((prod) => Card(
                  child: ListTile(
                    leading: const Icon(Icons.inventory, color: Colors.orange),
                    title: Text(prod.title, maxLines: 1, overflow: TextOverflow.ellipsis),
                    trailing: Text('\$${prod.price}', style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                  ),
                )),
              ],
            ),
          );
        },
      ),
    );
  }
}