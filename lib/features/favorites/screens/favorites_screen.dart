import 'package:flutter/material.dart';
import '../../product/screens/product_screen.dart';

class FavoritesScreen extends StatelessWidget {
  final List<Map<String, String>> foods;

  const FavoritesScreen({super.key, required this.foods});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Favoritos")),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: foods.map((food) {
          return ListTile(
            leading: Image.asset(food["image"]!, width: 50, fit: BoxFit.cover),
            title: Text(food["name"]!),
            trailing: const Icon(Icons.favorite, color: Colors.red),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ProductScreen(food: food)),
              );
            },
          );
        }).toList(),
      ),
    );
  }
}
