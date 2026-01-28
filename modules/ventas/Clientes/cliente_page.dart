import 'package:flutter/material.dart';
import '../../../widgets/base_layout.dart';

class ClientesPage extends StatefulWidget {
  const ClientesPage({super.key});

  @override
  State<ClientesPage> createState() => _ClientesPageState();
}

class _ClientesPageState extends State<ClientesPage> {
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, String>> clientes = [
    {
      "codigo": "C001",
      "nombre": "ABC Corporation",
      "email": "contacto@abc.com",
      "estado": "Activo",
      "logo": "assets/logos/abc.jpg",
    },
    {
      "codigo": "C002",
      "nombre": "XYZ Ltd",
      "email": "info@xyz.com",
      "estado": "Activo",
      "logo": "assets/logos/xyz.png",
    },
    {
      "codigo": "C003",
      "nombre": "Demo Client",
      "email": "demo@mail.com",
      "estado": "Inactivo",
      "logo": "",
    },
  ];

  void _openNuevoClienteDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return const _NuevoClienteDialog();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BaseLayout(
      currentRoute: "/ventas/clientes",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // HEADER
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Clientes",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600),
              ),
              ElevatedButton.icon(
                onPressed: _openNuevoClienteDialog,
                icon: const Icon(Icons.add),
                label: const Text("Nuevo cliente"),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // BUSCADOR
          TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: "Buscar cliente...",
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // TABLA
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: SingleChildScrollView(
                child: DataTable(
                  headingRowHeight: 48,
                  dataRowMinHeight: 48,
                  dataRowMaxHeight: 48,
                  columns: const [
                    DataColumn(label: Text("Empresa")),
                    DataColumn(label: Text("Código")),
                    DataColumn(label: Text("Email")),
                    DataColumn(label: Text("Estado")),
                    DataColumn(label: Text("Acciones")),
                  ],

                  rows: clientes.map((cliente) {
                    return DataRow(
                      cells: [
                        DataCell(Text(cliente["codigo"]!)),
                        DataCell(Text(cliente["nombre"]!)),
                        DataCell(Text(cliente["email"]!)),
                        DataCell(
                          Text(
                            cliente["estado"]!,
                            style: TextStyle(
                              color: cliente["estado"] == "Activo"
                                  ? Colors.green
                                  : Colors.red,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        DataCell(
                          Row(
                            children: [
                              CircleAvatar(
                                radius: 16,
                                backgroundColor: Colors.grey.shade200,
                                backgroundImage:
                                    cliente["logo"] != null &&
                                        cliente["logo"]!.isNotEmpty
                                    ? AssetImage(cliente["logo"]!)
                                    : null,
                                child:
                                    cliente["logo"] == null ||
                                        cliente["logo"]!.isEmpty
                                    ? const Icon(
                                        Icons.business,
                                        size: 16,
                                        color: Colors.grey,
                                      )
                                    : null,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  cliente["nombre"]!,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NuevoClienteDialog extends StatefulWidget {
  const _NuevoClienteDialog();

  @override
  State<_NuevoClienteDialog> createState() => _NuevoClienteDialogState();
}

class _NuevoClienteDialogState extends State<_NuevoClienteDialog> {
  final TextEditingController codigoController = TextEditingController();
  final TextEditingController nombreController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  String estado = "Activo";
  ImageProvider? logo;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: SizedBox(
        width: 520,
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Nuevo Cliente",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 24),

              // LOGO
              GestureDetector(
                onTap: () {
                  // demo: logo local
                  setState(() {
                    logo = const AssetImage("assets/logos/abc.png");
                  });
                },
                child: CircleAvatar(
                  radius: 36,
                  backgroundColor: Colors.grey.shade200,
                  backgroundImage: logo,
                  child: logo == null
                      ? const Icon(Icons.camera_alt, color: Colors.grey)
                      : null,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                "Click para añadir logo",
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 24),

              // CAMPOS
              _buildField("Código", codigoController),
              const SizedBox(height: 12),
              _buildField("Nombre", nombreController),
              const SizedBox(height: 12),
              _buildField("Email", emailController),

              const SizedBox(height: 12),

              // ESTADO
              DropdownButtonFormField<String>(
                initialValue: estado,
                decoration: const InputDecoration(labelText: "Estado"),
                items: const [
                  DropdownMenuItem(value: "Activo", child: Text("Activo")),
                  DropdownMenuItem(value: "Inactivo", child: Text("Inactivo")),
                ],
                onChanged: (value) {
                  setState(() => estado = value!);
                },
              ),

              const SizedBox(height: 24),

              // BOTONES
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Cancelar"),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton(
                    onPressed: () {
                      // demo: no guardamos aún
                      Navigator.pop(context);
                    },
                    child: const Text("Guardar"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField(String label, TextEditingController controller) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
