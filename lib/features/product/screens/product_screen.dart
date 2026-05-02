import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detalle"),
      ),
      body: Column(
        children: [
          // 🍱 Imagen
          _buildImage(),

          // 📄 Contenido
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: AppColors.background,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
              ),
              child: ListView(
                children: const [
                  _TitleSection(),
                  SizedBox(height: 10),
                  _MacroSection(),
                  SizedBox(height: 10),
                  _BenefitsSection(),
                ],
              ),
            ),
          ),

          // 🛒 Botón inferior
          _AddToCartButton(),
        ],
      ),
    );
  }
}

//
// 🍱 Imagen
//
Widget _buildImage() {
  return Container(
    height: 220,
    width: double.infinity,
    color: Colors.grey,
    child: const Center(
      child: Icon(Icons.fastfood, size: 80, color: Colors.white),
    ),
  );
}

//
// 🏷️ Título + precio
//
class _TitleSection extends StatelessWidget {
  const _TitleSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Bowl Fit de Pollo",
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 5),
        const Text(
          "S/ 18.90",
          style: TextStyle(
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
  const _MacroSection();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: const [
          _MacroItem(label: "Proteína", value: "35g"),
          _MacroItem(label: "Carbohidratos", value: "20g"),
          _MacroItem(label: "Grasas", value: "10g"),
          _MacroItem(label: "Calorías", value: "450 kcal"),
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

  const _MacroItem({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(color: AppColors.textPrimary),
          ),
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
// 🛒 Botón inferior
//
class _AddToCartButton extends StatelessWidget {
  const _AddToCartButton();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      color: Colors.white,
      child: SafeArea(
        child: ElevatedButton(
          onPressed: () {},
          child: const Text("Agregar al carrito"),
        ),
      ),
    );
  }
}