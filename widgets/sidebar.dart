import 'package:flutter/material.dart';

class Sidebar extends StatelessWidget {
  final Function(String route) onItemSelected;
  final String currentRoute;

  const Sidebar({
    super.key,
    required this.onItemSelected,
    required this.currentRoute,
  });

  @override
  Widget build(BuildContext context) {
    final bool ventasExpanded = currentRoute.startsWith("/ventas");

    return Container(
      width: 240,
      color: const Color(0xFFF5F7FA),
      padding: const EdgeInsets.symmetric(vertical: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(
            child: Text(
              "ERP Demo",
              style: TextStyle(
                color: Color(0xFF1A237E),
                fontSize: 22,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 30),

          // DASHBOARD
          _MainItem(
            label: "Dashboard",
            icon: Icons.dashboard,
            route: "/Inicio",
            currentRoute: currentRoute,
            onTap: onItemSelected,
          ),

          _MainItem(
            label: "Ventas",
            icon: Icons.shopping_cart,
            route: "/ventas",
            currentRoute: currentRoute,
            onTap: onItemSelected,
            forceSelected: currentRoute.startsWith("/ventas"),
          ),

          if (ventasExpanded)
            Padding(
              padding: const EdgeInsets.only(left: 56),
              child: Column(
                children: [
                  _SubItem("Clientes", "/ventas/clientes", currentRoute),
                  _SubItem("Artículos", "/ventas/articulos", currentRoute),
                  _SubItem("Ofertas", "/ventas/ofertas", currentRoute),
                  _SubItem("Pedidos", "/ventas/pedidos", currentRoute),
                  _SubItem("Facturas", "/ventas/facturas", currentRoute),
                ],
              ),
            ),

          // COMPRAS
          _MainItem(
            label: "Compras",
            icon: Icons.receipt,
            route: "/compras",
            currentRoute: currentRoute,
            onTap: onItemSelected,
          ),

          // ALMACÉN
          _MainItem(
            label: "Almacén",
            icon: Icons.inventory,
            route: "/almacen",
            currentRoute: currentRoute,
            onTap: onItemSelected,
          ),

          // USUARIOS
          _MainItem(
            label: "Usuarios",
            icon: Icons.people,
            route: "/usuarios",
            currentRoute: currentRoute,
            onTap: onItemSelected,
          ),
        ],
      ),
    );
  }
}

/* =======================
   WIDGETS AUXILIARES
======================= */

class _MainItem extends StatelessWidget {
  final String label;
  final IconData icon;
  final String route;
  final String currentRoute;
  final Function(String route) onTap;
  final bool forceSelected;

  const _MainItem({
    required this.label,
    required this.icon,
    required this.route,
    required this.currentRoute,
    required this.onTap,
    this.forceSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    final bool selected = forceSelected || currentRoute == route;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: route.isNotEmpty ? () => onTap(route) : null,
        child: Container(
          height: 48,
          margin: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: selected ? const Color(0xFF4D7CFE) : Colors.transparent,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              const SizedBox(width: 16),
              Icon(
                icon,
                size: 22,
                color: selected ? Colors.white : Colors.grey.shade600,
              ),
              const SizedBox(width: 16),
              Text(
                label,
                style: TextStyle(
                  fontSize: 16,
                  color: selected ? Colors.white : Colors.grey.shade700,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SubItem extends StatelessWidget {
  final String label;
  final String route;
  final String currentRoute;

  const _SubItem(this.label, this.route, this.currentRoute);

  @override
  Widget build(BuildContext context) {
    final bool selected = currentRoute == route;

    return InkWell(
      onTap: () => Navigator.pushReplacementNamed(context, route),
      child: Container(
        height: 36,
        alignment: Alignment.centerLeft,
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: selected ? const Color(0xFF4D7CFE) : Colors.grey.shade700,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
    );
  }
}
