import 'package:flutter/material.dart';
import '../../widgets/base_layout.dart';

class VentasPage extends StatelessWidget {
  const VentasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseLayout(
      currentRoute: "/ventas",
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Resumen de Ventas",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            const Text(
              "Estado general del módulo de ventas",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 24),

            // TARJETAS DE ACCIÓN
            Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                _ActionCard(
                  title: "Clientes",
                  subtitle: "Gestión de clientes",
                  icon: Icons.people,
                  color: const Color(0xFFE3F2FD),
                  iconColor: Colors.blue,
                  onTap: () => Navigator.pushNamed(context, "/ventas/clientes"),
                ),
                _ActionCard(
                  title: "Artículos",
                  subtitle: "Productos y servicios",
                  icon: Icons.inventory_2,
                  color: const Color(0xFFE8F5E9),
                  iconColor: Colors.green,
                  onTap: () =>
                      Navigator.pushNamed(context, "/ventas/articulos"),
                ),
                _ActionCard(
                  title: "Pedidos",
                  subtitle: "Pedidos de venta",
                  icon: Icons.shopping_cart_checkout,
                  color: const Color(0xFFFFF3E0),
                  iconColor: Colors.orange,
                  onTap: () => Navigator.pushNamed(context, "/ventas/pedidos"),
                ),
                _ActionCard(
                  title: "Facturas",
                  subtitle: "Facturación",
                  icon: Icons.receipt_long,
                  color: const Color(0xFFF3E5F5),
                  iconColor: Colors.purple,
                  onTap: () => Navigator.pushNamed(context, "/ventas/facturas"),
                ),
              ],
            ),

            const SizedBox(height: 32),

            // RESÚMENES (fake data demo)
            Row(
              children: const [
                _StatCard(title: "Ventas del mes", value: "€12.450"),
                SizedBox(width: 16),
                _StatCard(title: "Pedidos abiertos", value: "8"),
                SizedBox(width: 16),
                _StatCard(title: "Facturas pendientes", value: "3"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final Color iconColor;
  final VoidCallback onTap;

  const _ActionCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: 260,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 36, color: iconColor),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 4),
            Text(subtitle, style: const TextStyle(color: Colors.black54)),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;

  const _StatCard({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
