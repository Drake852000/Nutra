import 'package:flutter/material.dart';

// 🔥 CARRITO GLOBAL
List<Map<String, dynamic>> cartItems = [];

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  void removeItem(int index) {
    setState(() {
      cartItems.removeAt(index);
    });
  }

  // 🔥 CALCULAR TOTAL
  double getTotal() {
    double total = 0;

    for (var item in cartItems) {
      // "S/ 18.90" → 18.90
      final priceString = item["price"].replaceAll("S/", "").trim();
      final price = double.tryParse(priceString) ?? 0;

      total += price * item["quantity"];
    }

    return total;
  }

  @override
  Widget build(BuildContext context) {
    final total = getTotal();

    return Scaffold(
      appBar: AppBar(title: const Text("Carrito")),

      body: cartItems.isEmpty
          ? const Center(child: Text("Tu carrito está vacío"))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: cartItems.length,
                    itemBuilder: (context, index) {
                      final item = cartItems[index];

                      return Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          leading: Image.asset(
                            item["image"],
                            width: 50,
                            fit: BoxFit.cover,
                          ),
                          title: Text(item["name"]),
                          subtitle: Text("Cantidad: ${item["quantity"]}"),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () => removeItem(index),
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // 🔥 TOTAL + BOTÓN PAGAR
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(blurRadius: 5, color: Colors.black12),
                    ],
                  ),
                  child: SafeArea(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              "Total:",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "S/ ${total.toStringAsFixed(2)}",
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 10),

                        ElevatedButton(
                          onPressed: cartItems.isEmpty
                              ? null
                              : () {
                                  // 🔥 SIMULACIÓN DE PAGO
                                  showDialog(
                                    context: context,
                                    builder: (_) => AlertDialog(
                                      title: const Text("Pago exitoso"),
                                      content: Text(
                                        "Pagaste S/ ${total.toStringAsFixed(2)}",
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () {
                                            cartItems.clear();
                                            Navigator.pop(
                                              context,
                                            ); // cerrar dialog
                                            Navigator.pop(
                                              context,
                                            ); // volver atrás
                                            setState(() {});
                                          },
                                          child: const Text("OK"),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                          child: const Text("Pagar"),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}
