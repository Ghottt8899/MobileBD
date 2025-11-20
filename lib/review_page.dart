import 'package:flutter/material.dart';
import 'star_painter.dart';

class ReviewPage extends StatefulWidget {
  final String productName;
  const ReviewPage({super.key, required this.productName});

  @override
  State<ReviewPage> createState() => _ReviewPageState();
}

class _ReviewPageState extends State<ReviewPage> {
  double selectedRating = 0;

  Widget buildStar(double size, int index) {
    return GestureDetector(
      onTap: () => setState(() => selectedRating = index.toDouble()),
      child: SizedBox(
        width: size,
        height: size,
        child: CustomPaint(
            painter: StarPainter(
                color: index <= selectedRating ? Colors.amber : Colors.grey)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Leave a Review"),
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("How do you rate ${widget.productName}?",
                style:
                const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),

            Row(
              children: [
                buildStar(40, 1),
                buildStar(40, 2),
                buildStar(40, 3),
                buildStar(40, 4),
                buildStar(40, 5),
              ],
            ),

            const SizedBox(height: 25),

            const Text("Write your review"),
            const SizedBox(height: 8),

            TextField(
              maxLines: 4,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey.shade100,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none),
              ),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style:
                ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                onPressed: () {},
                child:
                const Text("Submit", style: TextStyle(fontSize: 18)),
              ),
            )
          ],
        ),
      ),
    );
  }
}
