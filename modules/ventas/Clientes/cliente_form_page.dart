import 'package:flutter/material.dart';
import '../../../widgets/base_layout.dart';

class ClienteFormPage extends StatelessWidget {
  const ClienteFormPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseLayout(
      currentRoute: "/ventas/clientes",
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Nuevo Cliente",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 20),
            TextField(decoration: const InputDecoration(labelText: "Nombre")),
            TextField(decoration: const InputDecoration(labelText: "NIF")),
            TextField(decoration: const InputDecoration(labelText: "Email")),
            TextField(decoration: const InputDecoration(labelText: "Teléfono")),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Guardar"),
            ),
          ],
        ),
      ),
    );
  }
}
