// lib/screens/edit_profile_screen.dart
import 'package:flutter/material.dart';

// Usamos tu nuevo color naranja como el accentOrange
const Color accentOrange = Color.fromARGB(255, 255, 68, 0);

class EditProfileScreen extends StatefulWidget {
  final String currentName;
  final String currentEmail;
  final String currentPhone;

  const EditProfileScreen({
    super.key,
    required this.currentName,
    required this.currentEmail,
    required this.currentPhone,
  });

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _nameController.text = widget.currentName;
    _emailController.text = widget.currentEmail;
    _phoneController.text = widget.currentPhone;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final Color fillColor = Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF2C2C2E) // Gris oscuro visible en modo oscuro
        : Colors.grey.shade100;   // Gris claro para el modo claro

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Editar Perfil',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: accentOrange, // Título naranja
          ),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(
          color: accentOrange, // Flecha naranja
          size: 28,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const SizedBox(height: 20),
              Stack(
                alignment: Alignment.bottomRight,
                children: [
                  const CircleAvatar(
                    radius: 60,
                    backgroundImage:
                        AssetImage('assets/images/profile_placeholder.jpg'),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.camera_alt),
                    style: IconButton.styleFrom(
                      backgroundColor: accentOrange,
                      foregroundColor: Colors.black,
                    ),
                  )
                ],
              ),
              const SizedBox(height: 30),

              // --- SECCIÓN DE MEMBRESÍA ---
              _buildMembershipSection(),
              const SizedBox(height: 30),

              // --- CAMPOS DE TEXTO ---
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: 'Nombre Completo',
                  prefixIcon: const Icon(Icons.person_outline),
                  filled: true,
                  fillColor: fillColor,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: const BorderSide(color: accentOrange, width: 1.5),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Por favor ingresa un nombre';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _emailController,
                decoration: InputDecoration(
                  labelText: 'Email',
                  prefixIcon: const Icon(Icons.email_outlined),
                  filled: true,
                  fillColor: fillColor,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: const BorderSide(color: accentOrange, width: 1.5),
                  ),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || !value.contains('@')) {
                    return 'Por favor ingresa un email válido';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _phoneController,
                decoration: InputDecoration(
                  labelText: 'Teléfono',
                  prefixIcon: const Icon(Icons.phone_outlined),
                  filled: true,
                  fillColor: fillColor,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30.0),
                    borderSide: const BorderSide(color: accentOrange, width: 1.5),
                  ),
                ),
                keyboardType: TextInputType.phone,
              ),
              
              const SizedBox(height: 40),

              // --- BOTÓN DE GUARDAR ---
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      final Map<String, String> updatedData = {
                        'name': _nameController.text,
                        'email': _emailController.text,
                        'phone': _phoneController.text,
                      };

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text('Perfil guardado con éxito')),
                      );

                      Navigator.pop(context, updatedData);
                    }
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: accentOrange,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: const StadiumBorder(),
                  ),
                  child: const Text(
                    'Guardar Cambios',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  // --- WIDGET AUXILIAR PARA LA MEMBRESÍA ---
  Widget _buildMembershipSection() {
    return Card(
      color: accentOrange, // Fondo naranja
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: ListTile(
          leading: const Icon(
            Icons.workspace_premium,
            color: Colors.white, // Ícono blanco
            size: 40,
          ),
          title: const Text(
            "1 Year of Unlimited Moviez",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white, // Texto blanco
            ),
          ),
          subtitle: const Text(
            "Expires on 05/08/2025",
            style: TextStyle(
              color: Colors.white70, // Texto blanco opaco
            ),
          ),
          
          // --- ¡CAMBIO AQUÍ! ---
          trailing: FilledButton(
            onPressed: () {
              // Lógica para ir a la pantalla de "Administrar Membresía"
            },
            style: FilledButton.styleFrom(
              backgroundColor: Colors.white, // Fondo blanco
              foregroundColor: accentOrange, // Letras naranjas
              shape: const StadiumBorder(),
            ),
            child: const Text("Manage"),
          ),
          // --- FIN DEL CAMBIO ---
        ),
      ),
    );
  }
}