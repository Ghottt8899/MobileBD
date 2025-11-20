import 'package:flutter/material.dart';
import 'product_details_page.dart';
import 'star_painter.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // ⭐ Custom Star
  Widget star(double size, double opacity) {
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
    final List<Map<String, dynamic>> products = [
      {
        "name": "FORM Smart Swim Goggles 2",
        "price": "\$135.00",
        "image": "assets/p1.jpg",
        "rating": 4.5,
        "stock": 15,
      },
      {
        "name": "FORM Smart Swim Goggles 1",
        "price": "\$95.00",
        "image": "assets/p2.1.jpg",
        "rating": 4.2,
        "stock": 18,
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      body: SafeArea(
        child: Column(
          children: [

            // ------------------ FIXED HEADER ------------------
            Container(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
              color: const Color(0xFFF6F7FB),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 22,
                        backgroundImage: AssetImage("assets/1.jpg"),
                      ),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text("Welcome Back",
                              style: TextStyle(fontSize: 13, color: Colors.black54)),
                          Text("Baterdene .B",
                              style:
                              TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ],
                  ),
                  Row(
                    children: const [
                      Icon(Icons.favorite_border, size: 26),
                      SizedBox(width: 12),
                      Icon(Icons.notifications_none, size: 26),
                    ],
                  ),
                ],
              ),
            ),

            // ------------------ SEARCH BAR ------------------
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                height: 45,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(50),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.search, color: Colors.black54),
                    SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "What's on your list?",
                          hintStyle: TextStyle(color: Colors.black38),
                        ),
                      ),
                    ),
                    Icon(Icons.tune, color: Colors.blue),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // ------------------ CATEGORY BAR ------------------
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.only(left: 20),
                children: [
                  _tag("All Products", true),
                  _tag("Swimming", false),
                  _tag("Goggles", false),
                  _tag("Swimwear", false),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // ------------------ MAIN CONTENT (ONLY THIS SCROLLS) ------------------
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // Banner
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: _banner(),
                    ),

                    const SizedBox(height: 20),

                    // Featured Title
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Text("Featured Products",
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold)),
                    ),

                    const SizedBox(height: 12),

                    // Featured List
                    SizedBox(
                      height: 260,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.only(left: 20),
                        itemCount: products.length,
                        itemBuilder: (context, index) {
                          return _featuredProduct(products[index], context);
                        },
                      ),
                    ),

                    const SizedBox(height: 25),

                    // Discount Section
                    _discountSection(products),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- TAG BUTTON ----------------
  Widget _tag(String text, bool selected) {
    return Container(
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: selected ? Colors.blue : Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.blue),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: selected ? Colors.white : Colors.blue,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // ---------------- Banner ----------------
  Widget _banner() {
    return Container(
      height: 140,
      decoration: BoxDecoration(
        color: Colors.blue.shade700,
        borderRadius: BorderRadius.circular(20),
        image: const DecorationImage(
          image: AssetImage("assets/banner.jpg"),
          fit: BoxFit.cover,
          opacity: 0.4,
        ),
      ),
      padding: const EdgeInsets.all(20),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Get 30% OFF on Swimwear!",
              style:
              TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
          SizedBox(height: 6),
          Text("Limited time offer. Shop now!",
              style: TextStyle(color: Colors.white70, fontSize: 14)),
          Spacer(),
          Chip(
            label: Text("Shop Now",
                style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
            backgroundColor: Colors.white,
          )
        ],
      ),
    );
  }

  // ---------------- Featured Product Card ----------------
  Widget _featuredProduct(Map<String, dynamic> p, BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => ProductDetailsPage(product: p)),
        );
      },
      child: Container(
        width: 180,
        margin: const EdgeInsets.only(right: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 6)
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
              child: Image.asset(
                p["image"],
                height: 130,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(p["price"],
                      style: const TextStyle(
                          color: Colors.blue,
                          fontSize: 17,
                          fontWeight: FontWeight.bold)),

                  const SizedBox(height: 4),

                  Row(
                    children: [
                      star(15, 1),
                      star(15, 1),
                      star(15, 1),
                      star(15, 0.3),
                      const SizedBox(width: 6),
                      Text("${p["rating"]} (201)",
                          style:
                          const TextStyle(fontSize: 12, color: Colors.grey)),
                    ],
                  ),

                  const SizedBox(height: 6),

                  Text(
                    p["name"],
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontWeight: FontWeight.w600, fontSize: 14),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- Discount Section ----------------
  Widget _discountSection(List<Map<String, dynamic>> products) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Text("Хямдралтай бүтээгдэхүүн",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        ),

        const SizedBox(height: 12),

        SizedBox(
          height: 260,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.only(left: 20),
            itemCount: products.length,
            itemBuilder: (context, index) {
              final p = products[index];

              return Container(
                width: 180,
                margin: const EdgeInsets.only(right: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: const [
                    BoxShadow(color: Colors.black12, blurRadius: 6)
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius:
                          const BorderRadius.vertical(top: Radius.circular(18)),
                          child: Image.asset(
                            p["image"],
                            height: 130,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),

                        Positioned(
                          top: 10,
                          left: 10,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Text(
                              "-30%",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12),
                            ),
                          ),
                        ),
                      ],
                    ),

                    Padding(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                p["price"],
                                style: const TextStyle(
                                    color: Colors.blue,
                                    fontSize: 17,
                                    fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(width: 6),
                              const Text(
                                "\$199",
                                style: TextStyle(
                                  decoration: TextDecoration.lineThrough,
                                  color: Colors.grey,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 4),

                          Row(
                            children: const [
                              Icon(Icons.star, size: 16, color: Colors.amber),
                              SizedBox(width: 4),
                              Text("4.5 (201)",
                                  style:
                                  TextStyle(color: Colors.grey, fontSize: 12)),
                            ],
                          ),

                          const SizedBox(height: 6),

                          Text(
                            p["name"],
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                fontWeight: FontWeight.w600, fontSize: 14),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
