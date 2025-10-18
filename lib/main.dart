import 'package:flutter/material.dart';

void main() {
  runApp(const RegistroApp());
}

class RegistroApp extends StatelessWidget {
  const RegistroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Registro de Usuario',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.pinkAccent),
        useMaterial3: true,
      ),
      home: const RegistroScreen(),
    );
  }
}

class RegistroScreen extends StatefulWidget {
  const RegistroScreen({super.key});

  @override
  State<RegistroScreen> createState() => _RegistroScreenState();
}

class _RegistroScreenState extends State<RegistroScreen> {
  final _formKey = GlobalKey<FormState>();
  String genero = 'Femenino';

  // Controladores
  final TextEditingController _controlController = TextEditingController();
  final TextEditingController _curpController = TextEditingController();
  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _apellidoPController = TextEditingController();
  final TextEditingController _apellidoMController = TextEditingController();
  final TextEditingController _usuarioController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  String estadoSeleccionado = 'Aguascalientes';
  int dia = 1;
  String mes = 'Enero';
  int anio = 1950;

  final List<String> estados = [
    'Aguascalientes',
    'Baja California',
    'Campeche',
    'Chiapas',
    'Chihuahua',
  ];

  final List<String> meses = [
    'Enero',
    'Febrero',
    'Marzo',
    'Abril',
    'Mayo',
    'Junio',
    'Julio',
    'Agosto',
    'Septiembre',
    'Octubre',
    'Noviembre',
    'Diciembre'
  ];

  // Expresión regular básica para validar CURP
  final RegExp curpRegex = RegExp(r'^[A-Z]{4}\d{6}[A-Z]{6}\d{2}$');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink[50],
      appBar: AppBar(
        backgroundColor: Colors.pinkAccent,
        title: const Text(
          'Registro de Usuario',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  // N° Control y CURP
                  Row(
                    children: [
                      Expanded(
                        child: _buildTextField(
                          controller: _controlController,
                          label: 'N° Control',
                          validator: (value) =>
                              value!.isEmpty ? 'Campo obligatorio' : null,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _buildTextField(
                          controller: _curpController,
                          label: 'CURP',
                          validator: (value) {
                            if (value!.isEmpty) return 'Campo obligatorio';
                            if (!curpRegex.hasMatch(value.toUpperCase())) {
                              return 'CURP inválida';
                            }
                            return null;
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('CURP generada (demo)'),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.pinkAccent,
                        ),
                        child: const Text(
                          'Generar',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),

                  _buildTextField(
                    controller: _nombreController,
                    label: 'Nombre(s)',
                    validator: (value) =>
                        value!.isEmpty ? 'Campo obligatorio' : null,
                  ),
                  const SizedBox(height: 10),

                  _buildTextField(
                    controller: _apellidoPController,
                    label: 'Apellido Paterno',
                    validator: (value) =>
                        value!.isEmpty ? 'Campo obligatorio' : null,
                  ),
                  const SizedBox(height: 10),

                  _buildTextField(
                    controller: _apellidoMController,
                    label: 'Apellido Materno',
                    validator: (value) =>
                        value!.isEmpty ? 'Campo obligatorio' : null,
                  ),
                  const SizedBox(height: 15),

                  Row(
                    children: [
                      Expanded(
                        child: _buildTextField(
                          controller: _usuarioController,
                          label: 'Usuario',
                          validator: (value) =>
                              value!.isEmpty ? 'Campo obligatorio' : null,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _buildTextField(
                          controller: _passwordController,
                          label: 'Password',
                          isPassword: true,
                          validator: (value) {
                            if (value!.isEmpty) return 'Campo obligatorio';
                            if (value.length < 6) {
                              return 'Mínimo 6 caracteres';
                            }
                            return null;
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),

                  // Género
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Género:",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: RadioListTile(
                          title: const Text('Femenino'),
                          value: 'Femenino',
                          groupValue: genero,
                          onChanged: (value) {
                            setState(() => genero = value!);
                          },
                        ),
                      ),
                      Expanded(
                        child: RadioListTile(
                          title: const Text('Masculino'),
                          value: 'Masculino',
                          groupValue: genero,
                          onChanged: (value) {
                            setState(() => genero = value!);
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),

                  // Fecha de nacimiento
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "Fecha de nacimiento:",
                      style:
                          TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      DropdownButton<int>(
                        value: dia,
                        items: List.generate(
                          31,
                          (index) => DropdownMenuItem(
                            value: index + 1,
                            child: Text('${index + 1}'),
                          ),
                        ),
                        onChanged: (value) => setState(() => dia = value!),
                      ),
                      const SizedBox(width: 10),
                      DropdownButton<String>(
                        value: mes,
                        items: meses
                            .map(
                              (m) =>
                                  DropdownMenuItem(value: m, child: Text(m)),
                            )
                            .toList(),
                        onChanged: (value) => setState(() => mes = value!),
                      ),
                      const SizedBox(width: 10),
                      DropdownButton<int>(
                        value: anio,
                        items: List.generate(
                          76,
                          (index) => DropdownMenuItem(
                            value: 1950 + index,
                            child: Text('${1950 + index}'),
                          ),
                        ),
                        onChanged: (value) => setState(() => anio = value!),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),

                  // Estado
                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      labelText: 'Estado',
                      border: OutlineInputBorder(),
                    ),
                    value: estadoSeleccionado,
                    items: estados
                        .map((e) =>
                            DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (value) =>
                        setState(() => estadoSeleccionado = value!),
                  ),
                  const SizedBox(height: 25),

                  // Botones
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Datos guardados correctamente'),
                                backgroundColor: Colors.green,
                              ),
                            );
                          }
                        },
                        icon: const Icon(Icons.save),
                        label: const Text('Guardar'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.pinkAccent,
                          foregroundColor: Colors.white,
                        ),
                      ),
                      OutlinedButton.icon(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: const Icon(Icons.exit_to_app),
                        label: const Text('Salir'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    bool isPassword = false,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: isPassword,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }
}
