import 'package:flutter/material.dart';
import '../models/product_model.dart';
import 'product_detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // Raporun 4. sayfasındaki ürün listesi simülasyonu
  final List<Product> products = const [
    Product(name: "iPhone 15 Pro", price: "\$999", image: "📱", description: "Titanium design, A17 Pro chip."),
    Product(name: "Macbook Pro 14", price: "\$1599", image: "💻", description: "M3 chip, liquid retina XDR."),
    Product(name: "iPad Air", price: "\$599", image: "平板", description: "M2 chip, ultra-fast wireless."),
    Product(name: "HomePod", price: "\$299", image: "🔊", description: "High-fidelity audio, smart assistant."),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Discover", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 26)),
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.shopping_bag_outlined))],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Find your product device", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 20),
            // GIFT STORE Banner
            Container(
              width: double.infinity, height: 130,
              decoration: BoxDecoration(color: Colors.orange[100], borderRadius: BorderRadius.circular(15)),
              child: const Center(child: Text("GIFT STORE", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.orange))),
            ),
            const SizedBox(height: 25),
            const Text("Products", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 15),
            // Raporun son sayfasındaki GridView yapısı
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // Yan yana 2 ürün
                childAspectRatio: 0.8,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
              ),
              itemCount: products.length,
              itemBuilder: (context, index) {
                final product = products[index];
                return GestureDetector(
                  onTap: () => Navigator.push(
                    context, 
                    MaterialPageRoute(builder: (context) => ProductDetailPage(product: product))
                  ),
                  child: Card(
                    elevation: 2,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(product.image, style: const TextStyle(fontSize: 40)),
                        const SizedBox(height: 10),
                        Text(product.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                        Text(product.price, style: const TextStyle(color: Colors.blue)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}