// lib/screens/profile_screen.dart
import 'package:flutter/material.dart';
import 'package:streaming_app/screens/edit_profile_screen.dart';
import 'package:google_fonts/google_fonts.dart'; 
// Borramos: import 'package:url_launcher/url_launcher.dart'; // <-- YA NO ESTÁ

const Color accentOrange = Color.fromARGB(255, 255, 68, 0);
enum ProfileTab { history, downloaded }

class ProfileScreen extends StatefulWidget {
  final VoidCallback onToggleTheme;
  const ProfileScreen({super.key, required this.onToggleTheme});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  ProfileTab _selectedTab = ProfileTab.history;

  // Variables de estado (memoria) para guardar la info del usuario
  String _userName = "Cristopher Nolan";
  String _userEmail = "Nolan@gmail.com";
  String _userPhone = "421 345 321";

  // --- BORRAMOS LA FUNCIÓN _launchURL ---

  // Función para ir a editar perfil y ESPERAR la data
  void _navigateToEditProfile() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditProfileScreen(
          currentName: _userName,
          currentEmail: _userEmail,
          currentPhone: _userPhone,
        ),
      ),
    );

    // Cuando la pantalla de edición regresa, actualizamos el estado
    if (result != null && result is Map<String, String>) {
      setState(() {
        _userName = result['name']!;
        _userEmail = result['email']!;
        _userPhone = result['phone']!;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isDarkMode = Theme.of(context).brightness == Brightness.dark;
    
    final Color unselectedButtonColor = isDarkMode
        ? const Color(0xFF1c1c1c)
        : Colors.grey.shade200;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'Mi Perfil',
          style: GoogleFonts.montserrat(
            fontWeight: FontWeight.w900,
            color: accentOrange,
            fontSize: 22,
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 60,
                  backgroundImage:
                      AssetImage('assets/images/profile_placeholder.jpg'),
                ),
                const SizedBox(height: 20),
                Text(
                  _userName, 
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      '1 Year of Unlimited Moviez',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: accentOrange,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'ACTIVE',
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
          
          // --- MODO OSCURO SWITCH ---
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
            child: Card(
              color: Theme.of(context).cardColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: ListTile(
                leading: Icon(isDarkMode ? Icons.dark_mode : Icons.light_mode),
                title: const Text('Modo Oscuro'),
                trailing: Switch(
                  value: isDarkMode,
                  onChanged: (value) {
                    widget.onToggleTheme();
                  },
                  thumbColor: MaterialStateProperty.resolveWith<Color?>((states) {
                    if (states.contains(MaterialState.selected)) {
                      return accentOrange;
                    }
                    return null;
                  }),
                  trackColor: MaterialStateProperty.resolveWith<Color?>((states) {
                     if (states.contains(MaterialState.selected)) {
                      return accentOrange.withOpacity(0.5);
                    }
                    return null;
                  }),
                ),
              ),
            ),
          ),
          
          // --- PESTAÑAS ---
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
            child: Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () {
                      setState(() {
                        _selectedTab = ProfileTab.history;
                      });
                    },
                    icon: const Icon(Icons.history),
                    label: const Text('Watch History'),
                    style: FilledButton.styleFrom(
                      backgroundColor: _selectedTab == ProfileTab.history
                          ? accentOrange
                          : unselectedButtonColor,
                      foregroundColor: _selectedTab == ProfileTab.history
                          ? Colors.black
                          : Colors.grey,
                      shape: const StadiumBorder(),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () {
                      setState(() {
                        _selectedTab = ProfileTab.downloaded;
                      });
                    },
                    icon: const Icon(Icons.download_done),
                    label: const Text('Downloaded'),
                    style: FilledButton.styleFrom(
                      backgroundColor: _selectedTab == ProfileTab.downloaded
                          ? accentOrange
                          : unselectedButtonColor,
                      foregroundColor: _selectedTab == ProfileTab.downloaded
                          ? Colors.black
                          : Colors.grey,
                      shape: const StadiumBorder(),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          // --- Lista de Películas (Expansión) ---
          Expanded(
            child: _selectedTab == ProfileTab.history
                ? _buildWatchHistoryList()
                : _buildDownloadedList(),
          ),
        ],
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToEditProfile,
        backgroundColor: accentOrange,
        child: const Icon(Icons.edit, color: Colors.black),
      ),
    );
  }

  // --- WIDGETS AUXILIARES ---

  Widget _buildWatchHistoryList() {
    final Color tileColor = Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF1c1c1c)
        : Colors.grey.shade200;

    return ListView(
      padding: EdgeInsets.zero,
      children: [
        _buildMovieListItem(
          title: "Fast & Furious X",
          description: "La familia enfrenta su amenaza más letal.",
          imagePath: "assets/images/fast_x.jpg",
          tileColor: tileColor,
        ),
        _buildMovieListItem(
          title: "F9: The Fast Saga",
          description: "El pasado de Dom regresa para atormentarlo.",
          imagePath: "assets/images/f9.jpg",
          tileColor: tileColor,
        ),
        _buildMovieListItem(
          title: "Fast & Furious: Hobbs & Shaw",
          description: "Rivales unidos por una causa mayor.",
          imagePath: "assets/images/hobbs_shaw.jpg",
          tileColor: tileColor,
        ),
        _buildMovieListItem(
          title: "The Fate of the Furious",
          description: "Dominic Toretto traiciona a la familia.",
          imagePath: "assets/images/f8.jpg",
          tileColor: tileColor,
        ),
      ],
    );
  }

  Widget _buildDownloadedList() {
    return const Padding(
      padding: EdgeInsets.all(20.0),
      child: Center(
        child: Text(
          'No movies downloaded yet.',
          style: TextStyle(color: Colors.grey, fontSize: 16),
        ),
      ),
    );
  }

  Widget _buildMovieListItem({
    required String title,
    required String description,
    required String imagePath,
    required Color tileColor,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
      child: ListTile(
        tileColor: tileColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(5.0),
          child: Image.asset(
            imagePath,
            width: 50,
            height: 75,
            fit: BoxFit.cover,
          ),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(description, style: const TextStyle(color: Colors.grey)),
        // Botón de Play sin funcionalidad de url_launcher
        trailing: IconButton(
          icon: const Icon(Icons.play_arrow),
          onPressed: () {}, // <--- FUNCIÓN VACÍA AHORA
        ),
      ),
    );
  }
}