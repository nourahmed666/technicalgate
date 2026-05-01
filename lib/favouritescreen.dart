
import 'package:flutter/material.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff8f8f8),

      
      appBar: AppBar(
        backgroundColor: const Color(0xffFF8C42),
        elevation: 0,
        title: const Text("Favorites"),
        centerTitle: true,
      ),

      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          favoriteItem(
            "Classic Burger",
            "\$8.99",
            "assets/images/burger1.jpeg",
          ),
          favoriteItem(
            "Double Cheese",
            "\$11.50",
            "assets/images/burger2.jpeg",
          ),
          favoriteItem(
            "Spicy Burger",
            "\$9.50",
            "assets/images/burger3.jpeg",
          ),
        ],
      ),
    );
  }

  Widget favoriteItem(String name, String price, String image) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            blurRadius: 6,
            color: Colors.black12,
            offset: Offset(0, 3),
          ),
        ],
      ),

      child: Row(
        children: [
          
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.asset(
              image,
              height: 70,
              width: 70,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(width: 12),

          
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  price,
                  style: const TextStyle(
                    color: Color(0xffFF8C42),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          
          Container(
            decoration: BoxDecoration(
              color: const Color(0xffFF8C42).withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: const Padding(
              padding: EdgeInsets.all(8),
              child: Icon(Icons.favorite, color: Color(0xffFF8C42)),
            ),
          ),
        ],
      ),
    );
  }
}
