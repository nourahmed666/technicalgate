import 'package:flutter/material.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),
      body: Column(
        children: [
         
          Stack(
            children: [
              Container(
                height: 300,
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Color.fromARGB(255, 254, 165, 10),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(40),
                    bottomRight: Radius.circular(40),
                  ),
                ),
              ),

              Positioned(
                top: 50,
                left: 10,
                child: IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                ),
              ),

              Positioned(
                top: 50,
                right: 10,
                child: IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.favorite_border, color: Colors.white),
                ),
              ),

              Positioned(
                top: 100,
                left: 0,
                right: 0,
                child: Image.asset(
                  "assets/images/burger1.jpeg",
                  height: 180,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          
          const Text(
            "Classic Beef Burger",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 8),

          const Text(
            "\$8.99",
            style: TextStyle(
              fontSize: 18,
              color: Colors.orange,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: const [
              infoItem(Icons.local_fire_department, "554 Kcal"),
              infoItem(Icons.access_time, "45 min"),
              infoItem(Icons.star, "4.8"),
            ],
          ),

          const SizedBox(height: 20),

          
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              "Juicy beef burger with fresh lettuce, tomato, cheese, and special sauce. Perfect taste with soft bun.",
              textAlign: TextAlign.center,
            ),
          ),

          const Spacer(),

          
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  "Add to Cart",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class infoItem extends StatelessWidget {
  final IconData icon;
  final String text;

  const infoItem(this.icon, this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.green),
        const SizedBox(height: 5),
        Text(text),
      ],
    );
  }
}