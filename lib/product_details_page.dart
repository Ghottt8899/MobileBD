import 'package:flutter/material.dart';
import 'review_page.dart';
import 'star_painter.dart';

class ProductDetailsPage extends StatelessWidget {
  final Map<String, dynamic> product;

  const ProductDetailsPage({super.key, required this.product});

  Widget buildStar(double size, double opacity) {
    return Opacity(
      opacity: opacity,
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(painter: StarPainter()),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double rating = product["rating"];
    int stock = product["stock"];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        title: Text(product["name"], style: const TextStyle(fontSize: 18)),
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black),
      ),

      body: Column(
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: Image.asset(product["image"], fit: BoxFit.cover),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product["price"],
                      style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.red)),
                  const SizedBox(height: 10),

                  Row(
                    children: [
                      buildStar(22, 1),
                      buildStar(22, 1),
                      buildStar(22, 1),
                      buildStar(22, 0.3),
                      const SizedBox(width: 6),
                      Text(
                        rating.toString(),
                        style:
                        const TextStyle(color: Colors.black54, fontSize: 14),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),
                  Text("$stock stocks left",
                      style: const TextStyle(color: Colors.orange)),

                  const SizedBox(height: 20),
                  const Text("Description",
                      style:
                      TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  const Text(
                    "High-quality product with excellent materials.",
                    style: TextStyle(fontSize: 14, color: Colors.black87),
                  ),

                  const SizedBox(height: 20),
                  const Divider(),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Customer Reviews",
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 18)),
                      TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) =>
                                      ReviewPage(productName: product["name"])),
                            );
                          },
                          child: const Text("Add Your Review"))
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),

      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        height: 80,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.green,
            shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          onPressed: () {},
          child: const Text("Add to Cart", style: TextStyle(fontSize: 18)),
        ),
      ),
    );
  }
}
