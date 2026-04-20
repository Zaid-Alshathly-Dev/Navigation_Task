import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: ProductListScreen(),
  ));
}

// الشاشة الأولى: قائمة المنتجات
class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Product List')),
      body: Center(
        child: ElevatedButton(
          child: const Text('View Details'),
          onPressed: () async {
            // 1. الانتقال للشاشة الثانية وتمرير اسم المنتج (Forward)
            // نستخدم await بانتظار النتيجة التي ستعود من Navigator.pop
            final result = await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const ProductDetailsScreen(productName: 'Smart Watch'),
              ),
            );

            // 2. استقبال النتيجة وإظهارها في SnackBar (Backward)
            if (context.mounted && result != null) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('$result')),
              );
            }
          },
        ),
      ),
    );
  }
}

class ProductDetailsScreen extends StatelessWidget {
  final String productName;

  const ProductDetailsScreen({super.key, required this.productName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Product Details')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Product: $productName', style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {

                
                Navigator.pop(context, 'Added to favorites');
              },
              child: const Text('Add to Favorites'),
            ),
          ],
        ),
      ),
    );
  }
}