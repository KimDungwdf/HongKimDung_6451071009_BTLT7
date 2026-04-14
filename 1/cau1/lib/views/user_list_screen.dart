import 'package:flutter/material.dart';
import '../common/widget/student_info.dart';
import '../controllers/user_controller.dart';
import '../data/models/user_model.dart';

class UserListScreen extends StatefulWidget {
  const UserListScreen({super.key});

  @override
  State<UserListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  // Khởi tạo Controller
  final UserController _userController = UserController();
  late Future<List<UserModel>> _futureUsers;

  @override
  void initState() {
    super.initState();
    // Yêu cầu Controller lấy data
    _futureUsers = _userController.getUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Danh bạ (Fetch API)'),
        backgroundColor: Colors.blueAccent,
      ),
      body: Column(
        children: [
          const StudentInfo(),
          Expanded(
            child: FutureBuilder<List<UserModel>>(
              future: _futureUsers,
              builder: (context, snapshot) {
                // 1. Trạng thái Loading
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } 
                // 2. Trạng thái Lỗi
                else if (snapshot.hasError) {
                  return Center(child: Text('${snapshot.error}', style: const TextStyle(color: Colors.red)));
                } 
                // 3. Trạng thái Trống
                else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('Không có dữ liệu.'));
                }

                // 4. Trạng thái Thành công
                final users = snapshot.data!;
                return ListView.builder(
                  itemCount: users.length,
                  itemBuilder: (context, index) {
                    final user = users[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Colors.blueAccent,
                          child: Text(user.name[0], style: const TextStyle(color: Colors.white)),
                        ),
                        title: Text(user.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Text(user.email),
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