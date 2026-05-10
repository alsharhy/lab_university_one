import 'package:flutter/material.dart';
import '../models/product.dart';
import 'product_details_screen.dart';
import '../FristScreen.dart';

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  final List<Product> products = const [
    Product(
      name: "Laptop",
      description:
          "A laptop is a portable personal computer, generally with a screen and alphanumeric keyboard in a shell that folds shut for portability.",
      price: 1000,
      imageUrl: "https://cdn-icons-png.flaticon.com/512/3659/3659899.png",
    ),
    Product(
      name: "iPhone",
      description:
          "iPhone is a smartphone designed and marketed by Apple Inc. It is a line of mobile phones that run on Apple's iOS mobile operating system.",
      price: 1000,
      imageUrl: "https://cdn-icons-png.flaticon.com/512/0/191.png",
    ),
    Product(
      name: "Samsung",
      description:
          "Samsung is a South Korean multinational electronics company headquartered in Samsung Town, Seoul. It is the world's largest manufacturer of smartphones, televisions, and memory chips.",
      price: 1200,
      imageUrl: "https://cdn-icons-png.flaticon.com/512/2171/2171120.png",
    ),
    Product(
      name: "Huawei",
      description:
          "Huawei is a Chinese multinational technology company headquartered in Shenzhen, Guangdong. It is the world's largest manufacturer of telecommunications equipment and the world's second-largest manufacturer of smartphones, behind Samsung.",
      price: 900,
      imageUrl: "https://cdn-icons-png.flaticon.com/512/2171/2171051.png",
    ),
    Product(
      name: "Xiaomi",
      description:
          "Xiaomi is a Chinese multinational electronics company headquartered in Beijing, China. It is the world's largest manufacturer of smartphones, televisions, and memory chips.",
      price: 700,
      imageUrl: "https://cdn-icons-png.flaticon.com/512/2171/2171129.png",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product List'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return Card(
            elevation: 2,
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              contentPadding: const EdgeInsets.all(8),
              leading: Hero(
                tag: 'product-${product.name}',
                child: Material(
                  color: Colors.transparent,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      product.imageUrl,
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              title: Text(
                product.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text('\$${product.price.toStringAsFixed(2)}'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),

              // navigation to product details screen
              onTap: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        ProductDetailsScreen(product: product),
                  ),
                );

                if (result != null && context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(result.toString()),
                      duration: const Duration(seconds: 2),
                      backgroundColor: Colors.green,
                    ),
                  );
                }
              },
            ),
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ElevatedButton.icon(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const FristScreen()),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepPurple,
            foregroundColor: Colors.white,
            elevation: 8,
            shadowColor: Colors.deepPurple.withOpacity(0.5),
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          icon: const Icon(Icons.arrow_forward_ios, size: 16),
          label: const Text(
            "Go to First Exercise",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
