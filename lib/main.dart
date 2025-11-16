// lib/main.dart
import 'package:flutter/material.dart';
import 'package:streaming_app/screens/movies_screen.dart';
import 'package:streaming_app/screens/profile_screen.dart';
import 'package:google_nav_bar/google_nav_bar.dart'; 

// Tu color naranja
const Color accentOrange = Color.fromARGB(255, 255, 68, 0);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.dark; 

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Streaming App',
      debugShowCheckedModeBanner: false,

      // --- ¡ARREGLO AQUÍ! ---
      // Le decimos a toda la app que use nuestro comportamiento SIN BRILLO
      builder: (context, child) {
        return ScrollConfiguration(
          behavior: const _NoGlowScrollBehavior(),
          child: child!,
        );
      },
      // --- FIN DEL ARREGLO ---

      // --- TEMA CLARO ---
      theme: ThemeData.light().copyWith(
        canvasColor: Colors.white,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: accentOrange,
          brightness: Brightness.light,
        ),
        primaryColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
        ),
        listTileTheme: const ListTileThemeData(
          iconColor: Colors.black,
          textColor: Colors.black,
        ),
        textTheme: const TextTheme(
          bodyLarge: TextStyle(color: Colors.black),
          bodyMedium: TextStyle(color: Colors.black),
        ),
        cardColor: Colors.white,
      ),

      // --- TEMA OSCURO ---
      darkTheme: ThemeData.dark().copyWith(
        canvasColor: Colors.black,
        scaffoldBackgroundColor: Colors.black, 
        colorScheme: ColorScheme.fromSeed(
          seedColor: accentOrange,
          brightness: Brightness.dark,
        ),
        primaryColor: Colors.blue,
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Colors.black,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
        ),
        listTileTheme: const ListTileThemeData(
          iconColor: Colors.white,
          textColor: Colors.white,
        ),
        cardColor: const Color(0xFF2a2a2a),
      ),

      themeMode: _themeMode,

      initialRoute: '/',
      routes: {
        '/': (context) => MainShell(onToggleTheme: _toggleTheme),
      },
    );
  }
}

// ... (La clase MainShell y _MainShellState no cambian) ...

class MainShell extends StatefulWidget {
  final VoidCallback onToggleTheme;
  const MainShell({super.key, required this.onToggleTheme});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = <Widget>[
      const MoviesScreen(),
      ProfileScreen(onToggleTheme: widget.onToggleTheme),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: screens,
      ),
      
      bottomNavigationBar: Container(
        // ... (Tu GNav no cambia) ...
        decoration: BoxDecoration(
          color: Theme.of(context).canvasColor,
          boxShadow: [
            BoxShadow(
              blurRadius: 20,
              color: Colors.black.withOpacity(.1),
            )
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 8),
            child: GNav(
              rippleColor: accentOrange.withOpacity(0.2),
              hoverColor: accentOrange.withOpacity(0.1),
              gap: 8,
              activeColor: Colors.black,
              iconSize: 24,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              duration: const Duration(milliseconds: 400),
              tabBackgroundColor: accentOrange,
              color: Colors.grey[600],
              mainAxisAlignment: MainAxisAlignment.center,
              
              tabs: const [
                GButton(
                  icon: Icons.movie_filter_outlined,
                  text: 'Películas',
                ),
                GButton(
                  icon: Icons.person_outline,
                  text: 'Mi Perfil',
                ),
              ],
              selectedIndex: _selectedIndex,
              onTabChange: (index) {
                _onItemTapped(index);
              },
            ),
          ),
        ),
      ),
    );
  }
}

// --- ¡NUEVA CLASE AL FINAL! ---
// Esta clase le dice a Flutter que no dibuje el brillo
class _NoGlowScrollBehavior extends ScrollBehavior {
  const _NoGlowScrollBehavior();
  @override
  Widget buildOverscrollIndicator(
      BuildContext context, Widget child, ScrollableDetails details) {
    return child;
  }
}