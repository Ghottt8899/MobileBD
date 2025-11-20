import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() => runApp(const StaticApp());

class StaticApp extends StatelessWidget {
  const StaticApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: GoogleFonts.montserratTextTheme(),
        scaffoldBackgroundColor: const Color(0xFFF5F6FA),
      ),
      home: const ImmutableWidget(),
    );
  }
}

class ImmutableWidget extends StatelessWidget {
  const ImmutableWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 10,
        backgroundColor: Colors.indigo.shade500,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(25)),
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.chair_alt_rounded, size: 24, color: Colors.white),
            const SizedBox(width: 8),
            Text(
              'Web',
              style: GoogleFonts.montserrat(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ],
        ),
        centerTitle: true,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 10),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              icon: const Icon(Icons.edit, color: Colors.white),
              onPressed: () {},
            ),
          ),
        ],
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Сандал",
              style: GoogleFonts.montserrat(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.indigo,
              ),
            ),
            const SizedBox(height: 40),

            // 🔥 CustomPaint → Зөвхөн Container ашигласан загвар
            const SizedBox(
              width: 200,
              height: 220,
              child: ChairContainer(),
            ),
          ],
        ),
      ),

      // ---------- DRAWER ----------
      drawer: Drawer(
        backgroundColor: const Color(0xFFF8F9FB),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF283593), Color(0xFF5C6BC0)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              margin: EdgeInsets.zero,
              padding: const EdgeInsets.all(10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const CircleAvatar(
                    radius: 40,
                    backgroundImage: AssetImage("assets/1.jpg"),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "Оюутан: Бат Дорж",
                    style: GoogleFonts.montserrat(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    "B24123457",
                    style: GoogleFonts.montserrat(
                      color: Colors.white70,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            // Info section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _infoItem("Салбар:", "Мэдээллийн технологи"),
                  _infoItem("Хөтөлбөр:", "Мэдээллийн систем"),
                  _infoItem("Ургын овог:", "Боржгон"),
                  _infoItem("Овог:", "Бат"),
                  _infoItem("Нэр:", "Эрдэнэ"),
                  _infoItem("Нас:", "20"),
                  _infoItem("Хүйс:", "Эр"),
                  const Divider(height: 30, color: Colors.black26),
                  _infoItem("Утас:", "999999999"),
                  _infoItem("Email:", "student@sict.edu.mn"),
                  _infoItem("Facebook:", "facebook.com/student"),
                  _infoItem(
                    "Хаяг:",
                    "УБ, БЗД, 22-р хороо, ШУТИС МХТС",
                  ),
                ],
              ),
            ),

            const Divider(thickness: 1, indent: 10, endIndent: 10),

            ListTile(
              leading: const Icon(Icons.home, color: Colors.indigo),
              title: Text("Home",
                  style: GoogleFonts.montserrat(
                      fontWeight: FontWeight.w600, fontSize: 16)),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.settings, color: Colors.indigo),
              title: Text("Settings",
                  style: GoogleFonts.montserrat(
                      fontWeight: FontWeight.w600, fontSize: 16)),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }

  // ---------------- INFO HELPER ----------------
  static Widget _infoItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: "$label ",
              style: GoogleFonts.montserrat(
                fontWeight: FontWeight.w700,
                color: Colors.indigo.shade700,
                fontSize: 15,
              ),
            ),
            TextSpan(
              text: value,
              style: GoogleFonts.montserrat(
                fontWeight: FontWeight.w500,
                color: Colors.black87,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ChairContainer extends StatelessWidget {
  const ChairContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [

        Positioned(
          top: 20,
          left: 40,
          right: 40,
          child: Container(
            height: 55,
            decoration: BoxDecoration(
              color: Colors.indigo.shade300,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),


        Positioned(
          top: 90,
          left: 30,
          right: 30,
          child: Container(
            height: 65,
            decoration: BoxDecoration(
              color: Colors.indigo.shade400,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),


        Positioned(
          top: 160,
          left: 45,
          child: Container(
            width: 20,
            height: 60,
            color: Colors.black,
          ),
        ),

        Positioned(
          top: 160,
          right: 45,
          child: Container(
            width: 20,
            height: 60,
            color: Colors.black,
          ),
        ),
      ],
    );
  }
}
