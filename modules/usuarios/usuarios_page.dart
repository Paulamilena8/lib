import 'package:flutter/material.dart';
import '../../widgets/base_layout.dart';

class UsuariosPage extends StatelessWidget {
  const UsuariosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const BaseLayout(
      currentRoute: "/usuarios",
      child: Center(child: Text("Módulo de Usuarios")),
    );
  }
}
