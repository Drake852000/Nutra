import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../product/screens/product_screen.dart';
import '../../profile/screens/profile_screen.dart';
import '../../cart/screens/cart_screen.dart'; // ✅ NUEVO IMPORT

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Nutra"),
        actions: [
          // 🛒 BOTÓN CARRITO (FUNCIONANDO)
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CartScreen()),
              );
            },
          ),

          // 👤 BOTÓN PERFIL
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfileScreen()),
              );
            },
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSearchBar(),
          _buildGoals(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(12),
              children: [
                const _SectionTitle(title: "Recomendado para ti"),
                const SizedBox(height: 10),
                ..._mockFoods.map((food) => _MockFoodCard(food: food)).toList(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

//
// 🔹 DATA SIMULADA CON IMÁGENES
//
final List<Map<String, String>> _mockFoods = [
  {
    "name": "Bowl Fit de Pollo",
    "calories": "450 kcal",
    "protein": "35g",
    "carbs": "20g",
    "fats": "10g",
    "price": "S/ 18.90",
    "image": "assets/images/bowl_pollo.jpg",
  },
  {
    "name": "Ensalada de Atún",
    "calories": "320 kcal",
    "protein": "28g",
    "carbs": "12g",
    "fats": "8g",
    "price": "S/ 16.50",
    "image": "assets/images/ensalada_atun.jpg",
  },
  {
    "name": "Bowl Vegano",
    "calories": "400 kcal",
    "protein": "20g",
    "carbs": "40g",
    "fats": "12g",
    "price": "S/ 17.00",
    "image": "assets/images/bowl_vegano.jpg",
  },
];

//
// 🔍 Buscador
//
Widget _buildSearchBar() {
  return Padding(
    padding: const EdgeInsets.all(12),
    child: TextField(
      decoration: InputDecoration(
        hintText: "Buscar comida saludable...",
        prefixIcon: const Icon(Icons.search),
        filled: true,
        fillColor: AppColors.primaryLight,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    ),
  );
}

//
// 🎯 Objetivos
//
Widget _buildGoals() {
  return SizedBox(
    height: 50,
    child: ListView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      children: const [
        _GoalChip(label: "🔥 Bajar grasa"),
        _GoalChip(label: "💪 Ganar músculo"),
        _GoalChip(label: "⚖️ Mantener"),
      ],
    ),
  );
}

//
// 🧩 Chip
//
class _GoalChip extends StatelessWidget {
  final String label;

  const _GoalChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(label),
    );
  }
}

//
// 🏷️ Título
//
class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(title, style: Theme.of(context).textTheme.titleLarge);
  }
}

//
// 🍱 Card con imagen
//
class _MockFoodCard extends StatelessWidget {
  final Map<String, String> food;

  const _MockFoodCard({required this.food});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ProductScreen(food: food)),
        );
      },
      child: Card(
        margin: const EdgeInsets.only(bottom: 12),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  food["image"]!,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      food["name"]!,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 5),
                    Text("🔥 ${food["calories"]}"),
                    Text(
                      "💪 ${food["protein"]} proteína",
                      style: const TextStyle(color: Colors.green),
                    ),
                    const SizedBox(height: 5),
                    Text(food["price"]!),
                  ],
                ),
              ),
              const Icon(Icons.add_circle, color: Colors.green),
            ],
          ),
        ),
      ),
    );
  }
}
