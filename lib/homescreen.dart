import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 40),

            const Text(
              "Order Your Food",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const Text("Fast and Free"),

            const SizedBox(height: 15),

            TextField(
              decoration: InputDecoration(
                hintText: "Search for food...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 15),

            const Text("Categories"),
            const SizedBox(height: 10),

            Row(
              children: const [
                Chip(label: Text("Burgers")),
                SizedBox(width: 10),
                Chip(label: Text("Pizza")),
                SizedBox(width: 10),
                Chip(label: Text("Sandwich")),
              ],
            ),

            const SizedBox(height: 15),

            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                children: [
                  foodItem("Classic Burger", "\$8.99", "assets/images/burger1.jpeg"),
                  foodItem("Double Cheese", "\$11.50", "assets/images/burger2.jpeg"),
                  foodItem("Spicy Burger", "\$9.50", "assets/images/burger3.jpeg"),
                  foodItem("Mushroom Burger", "\$10.20", "assets/images/burger4.jpeg"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget foodItem(String name, String price, String image) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Column(
        children: [
          Expanded(
            child: Image.asset(image, fit: BoxFit.cover),
          ),
          const SizedBox(height: 8),
          Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(price),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}