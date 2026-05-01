import 'package:flutter/material.dart';
import 'homescreen.dart';
import 'profilescreen.dart';
import 'detailscreen.dart';
import 'favouritescreen.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: MyTasksMenu(),
  ));
}

class MyTasksMenu extends StatelessWidget {
  const MyTasksMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Main Menu"),
        centerTitle: true,
        backgroundColor: Colors.orange,
      ),
      body: Center( 
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                "Welcome back!",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 40), 
              
              ElevatedButton(
                style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 15)),
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const HomeScreen())),
                child: const Text("Go to Home", style: TextStyle(fontSize: 16)),
              ),
              const SizedBox(height: 15),
              
              ElevatedButton(
                style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 15)),
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ProfileScreen())),
                child: const Text("Go to Profile", style: TextStyle(fontSize: 16)),
              ),
              const SizedBox(height: 15),
              
              ElevatedButton(
                style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 15)),
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const DetailsScreen())),
                child: const Text("Go to Details", style: TextStyle(fontSize: 16)),
              ),
              const SizedBox(height: 15),
              
              ElevatedButton(
                style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 15)),
                onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const FavoritesScreen())),
                child: const Text("Go to Favourite", style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}



