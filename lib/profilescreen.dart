import 'package:flutter/material.dart';


class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 255, 255),
      body: Column(
        children: [
          
          
         

          const SizedBox(height: 40),
          const Center(
            child: CircleAvatar(
              radius: 40,
              child: Icon(Icons.person,size: 40,),
            ),
          ),

           
          const Text(
            "Nour Ahmed",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const Text("nourahmed@gmail.com"),

          const SizedBox(height: 20),

          
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(12),
              children: [
                buildItem(Icons.edit, "Edit Profile"),
                buildItem(Icons.location_on, "My Addresses"),
                buildItem(Icons.history, "Order History"),
                buildItem(Icons.favorite, "Favorites"),
                buildItem(Icons.payment, "Payment Methods"),
                buildItem(Icons.settings, "Settings"),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildItem(IconData icon, String title) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.orange),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}
