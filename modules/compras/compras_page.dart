import 'package:flutter/material.dart';
import '../../widgets/base_layout.dart';

class ComprasPage extends StatelessWidget {
  const ComprasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const BaseLayout(
      currentRoute: "/compras",
      child: Center(child: Text("Módulo de Compras")),
    );
  }
}
