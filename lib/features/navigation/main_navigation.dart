import 'package:flutter/material.dart';

import '../home/screens/home_screen.dart';
import '../cart/screens/cart_screen.dart';
import '../favorites/screens/favorites_screen.dart';
import '../profile/screens/profile_screen.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int index = 0;

  late final List<Map<String, String>> foods;

  @override
  void initState() {
    super.initState();

    foods = [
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
    ];
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      const HomeScreen(),
      FavoritesScreen(foods: foods),
      const CartScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: screens[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (i) {
          setState(() {
            index = i;
          });
        },
        type: BottomNavigationBarType.fixed, // 👈 evita bugs de labels
        selectedItemColor: Colors.green, // opcional pero mejora UI
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Inicio"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Fav"),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "Cart",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Perfil"),
        ],
      ),
    );
  }
}
