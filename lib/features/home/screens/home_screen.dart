import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../product/screens/product_screen.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Nutra"),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            onPressed: () {},
          )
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
              children: const [
                _SectionTitle(title: "Recomendado para ti"),
                SizedBox(height: 10),
                _MockFoodCard(),
                _MockFoodCard(),
                _MockFoodCard(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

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
// 🧩 Chip de objetivo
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
// 🏷️ Título de sección
//
class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleLarge,
    );
  }
}

//
// 🍱 Card temporal (mock)
//
class _MockFoodCard extends StatelessWidget {
  const _MockFoodCard();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const ProductScreen(),
          ),
        );
      },
      child: Card(
        margin: const EdgeInsets.only(bottom: 12),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Bowl Fit de Pollo",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 5),
                    Text("🔥 450 kcal"),
                    Text(
                      "💪 35g proteína",
                      style: TextStyle(color: Colors.green),
                    ),
                    SizedBox(height: 5),
                    Text("S/ 18.90"),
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
