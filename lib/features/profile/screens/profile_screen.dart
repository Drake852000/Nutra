import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Perfil")),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 👤 Avatar
            const CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage("assets/images/user.jpg"), // opcional
            ),

            const SizedBox(height: 16),

            // 🧑 Nombre
            const Text(
              "Omar Choque",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            // 📧 Email
            const Text("omar@email.com", style: TextStyle(color: Colors.grey)),

            const SizedBox(height: 20),

            // 📊 Info fitness (alineado a tu app)
            _infoTile("Objetivo", "Bajar grasa"),
            _infoTile("Peso", "63 kg"),
            _infoTile("Altura", "1.65 m"),

            const SizedBox(height: 20),

            // 🔘 Botón editar (solo UI)
            ElevatedButton(
              onPressed: () {},
              child: const Text("Editar perfil"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoTile(String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
