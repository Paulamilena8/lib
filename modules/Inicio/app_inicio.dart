import 'package:flutter/material.dart';
import '../../widgets/base_layout.dart';

class InicioPage extends StatelessWidget {
  const InicioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const BaseLayout(
      currentRoute: "/Inicio",
      child: Center(child: Text("Dashboard • Estadísticas y KPIs")),
    );
  }
}
