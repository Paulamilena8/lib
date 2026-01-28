import 'package:flutter/material.dart';
import '../../widgets/base_layout.dart';

class AlmacenPage extends StatelessWidget {
  const AlmacenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const BaseLayout(
      currentRoute: "/almacen",
      child: Center(child: Text("Módulo de Almacen")),
    );
  }
}
