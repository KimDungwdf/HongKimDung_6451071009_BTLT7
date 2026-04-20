import 'package:flutter/material.dart';
import '../common/widgets/student_info.dart';
import '../controllers/post_controller.dart';
import '../data/models/post_model.dart';

class CreatePostScreen extends StatefulWidget {
  const CreatePostScreen({super.key});

  @override
  State<CreatePostScreen> createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final PostController _postController = PostController();
  
  // Controllers để lấy chữ từ TextField
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _bodyController = TextEditingController();

  bool _isLoading = false;
  String _serverResponse = ''; // Chuỗi để in kết quả từ server ra màn hình

  // Hàm xử lý khi bấm nút Đăng
  Future<void> _submitPost() async {
    // Kiểm tra rỗng
    if (_titleController.text.isEmpty || _bodyController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Vui lòng nhập đầy đủ tiêu đề và nội dung!')),
      );
      return;
    }

    setState(() {
      _isLoading = true; // Hiện vòng tròn loading
      _serverResponse = '';
    });

    try {
      // Gọi API tạo post
      PostModel result = await _postController.createNewPost(
        _titleController.text,
        _bodyController.text,
      );

      // In thông báo thành công (SnackBar)
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Post created successfully!'), backgroundColor: Colors.green),
        );
      }

      // Cập nhật kết quả server trả về ra màn hình
      setState(() {
        _serverResponse = 'Server Response:\nID bài viết: ${result.id}\nTiêu đề: ${result.title}\nNội dung: ${result.body}';
      });

      // Xóa trắng form sau khi đăng
      _titleController.clear();
      _bodyController.clear();

    } catch (e) {
      setState(() {
        _serverResponse = e.toString();
      });
    } finally {
      setState(() {
        _isLoading = false; // Tắt loading
      });
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tạo Bài Viết (POST)'),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const StudentInfo(),
              
              TextField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Tiêu đề (Title)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 15),
              
              TextField(
                controller: _bodyController,
                maxLines: 4, // Cho phép nhập nhiều dòng
                decoration: const InputDecoration(
                  labelText: 'Nội dung (Body)',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              
              // Nút Submit (Thay đổi thành vòng tròn quay nếu đang loading)
              ElevatedButton(
                onPressed: _isLoading ? null : _submitPost,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                child: _isLoading
                    ? const SizedBox(
                        height: 20, 
                        width: 20, 
                        child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2)
                      )
                    : const Text('Đăng Bài (Create Post)', style: TextStyle(fontSize: 18)),
              ),
              const SizedBox(height: 30),
              
              // Khu vực in kết quả (Response) từ Server
              if (_serverResponse.isNotEmpty)
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    border: Border.all(color: Colors.teal),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    _serverResponse,
                    style: const TextStyle(fontSize: 16, color: Colors.black87),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}