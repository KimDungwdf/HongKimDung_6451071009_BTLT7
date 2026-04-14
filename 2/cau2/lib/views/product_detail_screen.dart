import 'package:flutter/material.dart';
import '../common/widgets/student_info.dart';
import '../controllers/product_controller.dart';
import '../data/models/product_model.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  final ProductController _productController = ProductController();
  late Future<ProductModel> _futureProduct;

  @override
  void initState() {
    super.initState();
    // Giả sử ta muốn lấy sản phẩm có ID = 1
    _futureProduct = _productController.getProductDetail(1);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chi tiết Sản phẩm'),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const StudentInfo(),
            Expanded(
              child: FutureBuilder<ProductModel>(
                future: _futureProduct,
                builder: (context, snapshot) {
                  // Xử lý trạng thái đang tải (Loading)
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } 
                  // Xử lý trạng thái lỗi (Error)
                  else if (snapshot.hasError) {
                    return Center(
                      child: Text('Lỗi: ${snapshot.error}', style: const TextStyle(color: Colors.red)),
                    );
                  } 
                  // Xử lý khi không có dữ liệu
                  else if (!snapshot.hasData) {
                    return const Center(child: Text('Không tìm thấy sản phẩm.'));
                  }

                  // Lấy dữ liệu thành công
                  final product = snapshot.data!;

                  // Sử dụng Column để bố trí giao diện chi tiết từ trên xuống
                  return SingleChildScrollView( // Dùng SingleChildScrollView để đề phòng nội dung quá dài bị lẹm màn hình
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Hiển thị ảnh (từ link mạng)
                        Center(
                          child: Image.network(
                            product.image,
                            height: 200,
                            fit: BoxFit.contain,
                          ),
                        ),
                        const SizedBox(height: 20),
                        
                        // Tiêu đề sản phẩm
                        Text(
                          product.title,
                          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 10),
                        
                        // Giá tiền
                        Text(
                          'Giá: \$${product.price}',
                          style: const TextStyle(fontSize: 20, color: Colors.red, fontWeight: FontWeight.bold),
                        ),
                        const Divider(height: 30, thickness: 2),
                        
                        // Mô tả
                        const Text(
                          'Mô tả sản phẩm:',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          product.description,
                          style: const TextStyle(fontSize: 16, height: 1.5),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}