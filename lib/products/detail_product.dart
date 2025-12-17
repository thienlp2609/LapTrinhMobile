import 'package:flutter/material.dart';
import 'api_dio.dart';

class DetailProductScreen extends StatelessWidget {
  final ProductModel product;
  const DetailProductScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Sản phẩm nền trắng cho đẹp
      appBar: AppBar(title: const Text("Chi Tiết Sản Phẩm")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 300),
                child: Image.network(product.image, fit: BoxFit.contain),
              ),
            ),
            const SizedBox(height: 30),
            Text(product.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text('\$${product.price.toStringAsFixed(2)}', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor)),
            const SizedBox(height: 20),
            const Divider(),
            const SizedBox(height: 10),
            const Text('Mô tả', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(product.description, style: const TextStyle(fontSize: 16, height: 1.5, color: Colors.black87), textAlign: TextAlign.justify),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                child: const Text("Thêm vào giỏ hàng"),
              ),
            )
          ],
        ),
      ),
    );
  }
}