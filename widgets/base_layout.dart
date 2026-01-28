import 'package:flutter/material.dart';
import 'sidebar.dart';

class BaseLayout extends StatelessWidget {
  final String currentRoute;
  final Widget child;

  const BaseLayout({
    super.key,
    required this.currentRoute,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F5),
      body: Row(
        children: [
          // SIDEBAR
          Sidebar(
            currentRoute: currentRoute,
            onItemSelected: (route) {
              if (route != currentRoute) {
                Navigator.pushReplacementNamed(context, route);
              }
            },
          ),

          // CONTENIDO
          Expanded(
            child: Column(
              children: [
                // TOP BAR
                Container(
                  height: 60,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  alignment: Alignment.centerLeft,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(color: Colors.black12, blurRadius: 4),
                    ],
                  ),
                  child: Text(
                    _getTitleFromRoute(currentRoute),
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                // BODY
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: child,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 👇 ESTE MÉTODO DEBE ESTAR AQUÍ DENTRO
  String _getTitleFromRoute(String route) {
    final parts = route.split('/').where((e) => e.isNotEmpty).toList();

    if (parts.isEmpty) return "ERP Demo";

    final title = parts.last;
    return title[0].toUpperCase() + title.substring(1);
  }
}
