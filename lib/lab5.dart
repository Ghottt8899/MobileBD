import 'package:flutter/material.dart';
import 'home_page.dart';
import 'category_page.dart';

// ❗ Хэрвээ star_painter.dart-ийг зөвхөн HOME болон CATEGORY дээр ашиглах бол
// lab5.dart-д import хийх шаардлагагүй.
// → Энэ import-ийг зөвхөн star ашиглах page-доо хийнэ.

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: AliExpressHome(),
  ));
}

class AliExpressHome extends StatefulWidget {
  const AliExpressHome({super.key});

  @override
  State<AliExpressHome> createState() => _AliExpressHomeState();
}

class _AliExpressHomeState extends State<AliExpressHome> {
  int _currentIndex = 0;

  late final List<Widget> pages;

  @override
  void initState() {
    super.initState();
    pages = const [
      HomePage(),         // 🟦 Home UI
      CategoryPage(),     // 🟧 Category UI
      Dummy("Cart"),      // 🟩 Cart
      Dummy("Account"),   // 🟪 Account
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: pages,
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.redAccent,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.storefront), label: "Categorie"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart_outlined), label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Account"),
        ],
      ),
    );
  }
}

class Dummy extends StatelessWidget {
  final String title;
  const Dummy(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        title,
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
      ),
    );
  }
}
