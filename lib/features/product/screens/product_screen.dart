import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../cart/screens/cart_screen.dart'; // ✅ IMPORT

class ProductScreen extends StatelessWidget {
  final Map<String, String> food;

  const ProductScreen({super.key, required this.food});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detalle")),
      body: Column(
        children: [
          // 🔥 Imagen dinámica
          _buildImage(food["image"]!),

          Expanded(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              child: ListView(
                children: [
                  _TitleSection(food: food),
                  const SizedBox(height: 10),
                  _MacroSection(food: food),
                  const SizedBox(height: 10),
                  const _BenefitsSection(),
                ],
              ),
            ),
          ),

          // 🔥 BOTÓN CON LÓGICA
          _AddToCartButton(food: food),
        ],
      ),
    );
  }
}

//
// 🍱 Imagen dinámica con overlay
//
Widget _buildImage(String imagePath) {
  return Stack(
    children: [
      SizedBox(
        height: 220,
        width: double.infinity,
        child: Image.asset(imagePath, fit: BoxFit.cover),
      ),
      Container(
        height: 220,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.black.withOpacity(0.3), Colors.transparent],
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
          ),
        ),
      ),
    ],
  );
}

//
// 🏷️ Título + precio
//
class _TitleSection extends StatelessWidget {
  final Map<String, String> food;

  const _TitleSection({required this.food});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(food["name"]!, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 5),
        Text(
          food["price"]!,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryDark,
          ),
        ),
      ],
    );
  }
}

//
// 💪 Macros
//
class _MacroSection extends StatelessWidget {
  final Map<String, String> food;

  const _MacroSection({required this.food});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          _MacroItem(label: "Proteína", value: food["protein"]!),
          _MacroItem(label: "Carbohidratos", value: food["carbs"]!),
          _MacroItem(label: "Grasas", value: food["fats"]!),
          _MacroItem(label: "Calorías", value: food["calories"]!),
        ],
      ),
    );
  }
}

//
// 📊 Item de macro
//
class _MacroItem extends StatelessWidget {
  final String label;
  final String value;

  const _MacroItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppColors.textPrimary)),
          Text(
            value,
            style: const TextStyle(
              color: AppColors.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

//
// 🧠 Beneficios
//
class _BenefitsSection extends StatelessWidget {
  const _BenefitsSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          "¿Por qué elegir este plato?",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.primaryDark,
          ),
        ),
        SizedBox(height: 8),
        Text("✔️ Alto en proteína"),
        Text("✔️ Bajo en grasa"),
        Text("✔️ Ideal para definir"),
      ],
    );
  }
}

//
// 🛒 BOTÓN (ÚNICA PARTE MODIFICADA)
//
class _AddToCartButton extends StatefulWidget {
  final Map<String, String> food;

  const _AddToCartButton({required this.food});

  @override
  State<_AddToCartButton> createState() => _AddToCartButtonState();
}

class _AddToCartButtonState extends State<_AddToCartButton> {
  int quantity = 1;

  void addToCart() {
    final index = cartItems.indexWhere(
      (item) => item["name"] == widget.food["name"],
    );

    if (index != -1) {
      cartItems[index]["quantity"] += quantity;
    } else {
      cartItems.add({...widget.food, "quantity": quantity});
    }

    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CartScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      color: Colors.white,
      child: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 🔢 selector cantidad
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {
                    if (quantity > 1) setState(() => quantity--);
                  },
                  icon: const Icon(Icons.remove_circle),
                ),
                Text(quantity.toString(), style: const TextStyle(fontSize: 18)),
                IconButton(
                  onPressed: () {
                    setState(() => quantity++);
                  },
                  icon: const Icon(Icons.add_circle),
                ),
              ],
            ),

            const SizedBox(height: 8),

            ElevatedButton(
              onPressed: addToCart,
              child: Text("Agregar ($quantity) al carrito"),
            ),
          ],
        ),
      ),
    );
  }
}
