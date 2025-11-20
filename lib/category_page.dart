import 'package:flutter/material.dart';

class CategoryPage extends StatefulWidget {
  const CategoryPage({super.key});

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  int selectedCategory = 0;

  final List<Map<String, dynamic>> categories = [
    {"icon": Icons.visibility, "name": "Goggles"},
    {"icon": Icons.checkroom, "name": "T-Shirts"},
    {"icon": Icons.shopping_bag_outlined, "name": "Trunks"},
    {"icon": Icons.work_outline, "name": "Swim Bag"},
    {"icon": Icons.child_care, "name": "Kids"},
  ];


  final List<Map<String, dynamic>> products = [
    {
      "name": "Zone3 Attack Swim Goggles",
      "price": "\$135.00",
      "img": "assets/p1.jpg",
      "stars": 4.5,
      "stock": 15
    },
    {
      "name": "Big Frame Competition Goggles",
      "price": "\$145.00",
      "img": "assets/p2.1.jpg",
      "stars": 4.0,
      "stock": 18
    },
    {
      "name": "Professional Swim Goggles",
      "price": "\$105.00",
      "img": "assets/p2.2.jpg",
      "stars": 4.2,
      "stock": 12
    },
    {
      "name": "Kids Swim Goggles",
      "price": "\$94.00",
      "img": "assets/1.jpg",
      "stars": 4.8,
      "stock": 20
    },
    {
      "name": "Zone3 Attack Swim Goggles",
      "price": "\$135.00",
      "img": "assets/p1.jpg",
      "stars": 4.5,
      "stock": 15
    },
    {
      "name": "Big Frame Competition Goggles",
      "price": "\$145.00",
      "img": "assets/p2.1.jpg",
      "stars": 4.0,
      "stock": 18
    },
    {
      "name": "Professional Swim Goggles",
      "price": "\$105.00",
      "img": "assets/p2.2.jpg",
      "stars": 4.2,
      "stock": 12
    },
    {
      "name": "Kids Swim Goggles",
      "price": "\$94.00",
      "img": "assets/1.jpg",
      "stars": 4.8,
      "stock": 20
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFF3FA),

      // ---------------- APP BAR ----------------
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.3,
        leading: const Icon(Icons.arrow_back_ios_new, color: Colors.black),
        title: Container(
          height: 36,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: const Color(0xFFF2F4F7),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: const [
              Icon(Icons.search, color: Colors.grey),
              SizedBox(width: 8),
              Text("Men’s Fashion", style: TextStyle(color: Colors.grey)),
            ],
          ),
        ),
        actions: const [
          Icon(Icons.filter_alt_outlined, color: Colors.black),
          SizedBox(width: 12),
        ],
      ),

      body: Stack(
        children: [
          Column(
            children: [
              // ------------- TOP CATEGORY TABS -------------
              SizedBox(
                height: 90,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.all(12),
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    bool active = (index == selectedCategory);
                    return GestureDetector(
                      onTap: () {
                        setState(() => selectedCategory = index);
                      },
                      child: Container(
                        width: 80,
                        margin: const EdgeInsets.only(right: 12),
                        decoration: BoxDecoration(
                          color: active ? Colors.blue.shade50 : Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                              color:
                              active ? Colors.blue : Colors.grey.shade300),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(categories[index]["icon"],
                                color:
                                active ? Colors.blue : Colors.grey.shade500,
                                size: 27),
                            const SizedBox(height: 6),
                            Text(
                              categories[index]["name"],
                              style: TextStyle(
                                fontSize: 12,
                                color: active
                                    ? Colors.blue
                                    : Colors.grey.shade700,
                              ),
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              // ------------- PRODUCT LIST ---------------
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(12),
                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 14,
                    crossAxisSpacing: 14,
                    childAspectRatio: 0.66,
                  ),
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    return _productCard(products[index]);
                  },
                ),
              ),
            ],
          ),

          // ---------- BOTTOM CART BAR ----------
          Positioned(
            bottom: 15,
            left: 20,
            right: 20,
            child: Container(
              height: 52,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(40),
              ),
              child: Center(
                child: Text(
                  "View your cart   3x   \$256.00",
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  // ---------------- PRODUCT CARD UI ----------------
  Widget _productCard(Map<String, dynamic> p) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
              color: Colors.black12, blurRadius: 5, offset: Offset(0, 3))
        ],
      ),
      child: Column(
        children: [
          // Product Image
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
            child: Image.asset(p["img"],
                height: 130, width: double.infinity, fit: BoxFit.cover),
          ),

          const SizedBox(height: 8),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(p["price"],
                    style: const TextStyle(
                        color: Colors.blue,
                        fontSize: 17,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text("${p["stock"]} Stocks Left",
                    style: const TextStyle(fontSize: 11, color: Colors.orange)),
                const SizedBox(height: 3),
                Row(
                  children: [
                    const Icon(Icons.star,
                        size: 16, color: Colors.amber),
                    Text("${p["stars"]} (201)",
                        style:
                        const TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
                const SizedBox(height: 6),
                Text(p["name"],
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        fontWeight: FontWeight.w600, fontSize: 13)),
              ],
            ),
          ),

          const Spacer(),

          // Favorite Heart
          const Padding(
            padding: EdgeInsets.only(right: 10, bottom: 8),
            child: Align(
              alignment: Alignment.centerRight,
              child: Icon(Icons.favorite_border, color: Colors.red),
            ),
          )
        ],
      ),
    );
  }
}
