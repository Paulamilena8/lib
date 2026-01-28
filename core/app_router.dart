import 'package:flutter/material.dart';
import '../modules/Inicio/app_inicio.dart';
import '../modules/login/app_login.dart';
import '../modules/ventas/ventas_page.dart';
import '../modules/compras/compras_page.dart';
import '../modules/almacen/almacen_page.dart';
import '../modules/usuarios/usuarios_page.dart';
import '../modules/ventas/Clientes/cliente_page.dart';

class AppRouter {
  static Map<String, WidgetBuilder> routes = {
    '/': (context) => const LoginPage(),
    '/Inicio': (context) => const InicioPage(),
    '/ventas': (context) => const VentasPage(),
    '/ventas/clientes': (context) => const ClientesPage(),
    '/compras': (context) => const ComprasPage(),
    '/almacen': (context) => const AlmacenPage(),
    '/usuarios': (context) => const UsuariosPage(),
  };
}
