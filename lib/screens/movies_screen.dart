// lib/screens/movies_screen.dart
import 'package:flutter/material.dart';
import 'package:streaming_app/screens/movie_detail_screen.dart';
import 'package:google_fonts/google_fonts.dart'; 

const Color accentOrange = Color.fromARGB(255, 248, 59, 1);

// --- MODELO DE DATOS ---
class Movie {
  final String title;
  final String description;
  final String posterPath;
  final double rating;
  final String duration;

  Movie({
    required this.title,
    required this.description,
    required this.posterPath,
    required this.rating,
    required this.duration,
  });
}

// --- DATOS DE PELÍCULAS (Actualizado) ---
final List<Movie> estrenosMovies = [
  Movie(
    title: "Avatar: The Way of Water",
    description: "Jake Sully vive con su nueva familia en el planeta Pandora. Una amenaza conocida regresa para terminar lo que empezaron.",
    posterPath: "assets/images/avatar_twow.jpg",
    rating: 4.5,
    duration: "3h 12m",
  ),
  Movie(
    title: "Deadpool & Wolverine",
    description: "Wolverine se recupera de sus heridas cuando se cruza con el bocazas, Deadpool.",
    posterPath: "assets/images/deadpool_wolverine.jpg",
    rating: 5.0,
    duration: "2h 07m",
  ),
  Movie(
    title: "Captain America 4",
    description: "Sam Wilson asume el manto del Capitán América y se enfrenta a una nueva amenaza global.",
    posterPath: "assets/images/captain_america_4.jpg",
    rating: 4.8,
    duration: "2h 30m",
  ),
  Movie(
    title: "Thunderbolts",
    description: "Un grupo de antihéroes es enviado a misiones peligrosas por el gobierno.",
    posterPath: "assets/images/thunderbolts.jpg",
    rating: 4.5,
    duration: "2h 15m",
  ),
];

final List<Movie> nuevosLanzamientosMovies = [
  Movie(
    title: "Fast & Furious X",
    description: "La familia enfrenta su amenaza más letal.",
    posterPath: "assets/images/fast_x.jpg",
    rating: 4.2,
    duration: "2h 21m",
  ),
  Movie(
    title: "Spider-Man: No Way Home",
    description: "Con su identidad revelada, Peter Parker pide ayuda al Doctor Strange. Un hechizo sale mal y libera a los villanos más peligrosos.",
    posterPath: "assets/images/spiderman_nwh.jpg",
    rating: 4.7,
    duration: "2h 28m",
  ),
  Movie(
    title: "Avengers: Endgame",
    description: "Los Vengadores restantes se unen para revertir el chasquido de Thanos.",
    posterPath: "assets/images/avengers_endgame.jpg",
    rating: 4.9,
    duration: "3h 02m",
  ),
  Movie(
    title: "F9: The Fast Saga",
    description: "El pasado de Dom regresa para atormentarlo.",
    posterPath: "assets/images/f9.jpg",
    rating: 4.5,
    duration: "2h 23m",
  ),
];

final List<Movie> accionMovies = [
  // --- ¡NUEVA PELÍCULA AÑADIDA AQUÍ! ---
  Movie(
    title: "Fast & Furious 7",
    description: "Tras la muerte de Han, el equipo de Dom debe unirse para detener a un asesino a sueldo.",
    posterPath: "assets/images/fast7_poster.jpg", // <-- Nueva imagen
    rating: 4.8,
    duration: "2h 17m",
  ),
  // --- FIN DE LA NUEVA PELÍCULA ---
  Movie(
    title: "Iron Man",
    description: "Un multimillonario construye un traje blindado y decide proteger el mundo.",
    posterPath: "assets/images/iron_man.jpg",
    rating: 4.7,
    duration: "2h 06m",
  ),
  Movie(
    title: "Hobbs & Shaw",
    description: "Rivales unidos por una causa mayor.",
    posterPath: "assets/images/hobbs_shaw.jpg",
    rating: 4.0,
    duration: "2h 17m",
  ),
];


class MoviesScreen extends StatefulWidget {
  const MoviesScreen({super.key});

  @override
  State<MoviesScreen> createState() => _MoviesScreenState();
}

class _MoviesScreenState extends State<MoviesScreen> {
  int _selectedEstrenoIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'YaraPlus',
          style: GoogleFonts.leagueSpartan(
            fontWeight: FontWeight.w900,
            color: accentOrange,
            fontSize: 28,
          ),
        ),
        centerTitle: true,
        leading: Padding(
          padding: const EdgeInsets.only(left: 15.0),
          child: GestureDetector(
            onTap: () {
              // Lógica para abrir un menú lateral (drawer)
            },
            child: const Icon(Icons.grid_view_rounded, color: accentOrange, size: 28),
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 15.0),
            child: Icon(Icons.notifications_outlined, color: accentOrange, size: 28),
          ),
        ],
      ),
      
      body: Stack(
        children: [
          // 1. FONDO CON EFECTO RADIAL DE BRILLO
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: RadialGradient(
                  center: Alignment(0.0, -0.6),
                  radius: 1.0,
                  colors: [
                    Color(0xFF2E1000),
                    Colors.black,      
                  ],
                  stops: [0.0, 1.0],
                ),
              ),
            ),
          ),
          
          // 2. CONTENIDO (ListView)
          ListView(
            children: [
              _buildEstrenosCarousel(),
              _buildCategoryRow(
                context,
                title: "Nuevos Lanzamientos",
                movies: nuevosLanzamientosMovies,
              ),
              _buildCategoryRow(
                context,
                title: "Acción",
                movies: accionMovies,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildEstrenosCarousel() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 15.0),
          child: Text(
            "Estrenos",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(
          height: 250,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            itemCount: estrenosMovies.length,
            itemBuilder: (context, index) {
              return _buildEstrenoCard(context, index, estrenosMovies[index]);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildEstrenoCard(BuildContext context, int index, Movie movie) {
    final bool isSelected = _selectedEstrenoIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedEstrenoIndex = index;
        });
        
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        width: isSelected ? 180 : 100,
        margin: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Stack(
          alignment: Alignment.bottomLeft,
          children: [
            Positioned.fill(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(25.0),
                child: Image.asset(
                  movie.posterPath,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            if (isSelected)
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(25.0),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.9)
                      ],
                      stops: const [0.5, 1.0],
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          movie.title,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          movie.description,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.8),
                            fontSize: 12,
                          ),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryRow(BuildContext context, {required String title, required List<Movie> movies}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20.0, top: 15.0, bottom: 15.0),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(
          height: 280,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            itemCount: movies.length,
            itemBuilder: (context, index) {
              return _buildMovieCard(context, movie: movies[index]);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildMovieCard(BuildContext context, {required Movie movie}) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MovieDetailScreen(movie: movie),
          ),
        );
      },
      child: Container(
        width: 150,
        margin: const EdgeInsets.symmetric(horizontal: 10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10.0),
              child: Image.asset(
                movie.posterPath,
                height: 200,
                width: 150,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              movie.title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 5),
            Text(
              movie.duration,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 5),
            _buildStarRating(movie.rating),
          ],
        ),
      ),
    );
  }

  Widget _buildStarRating(double rating) {
    List<Widget> stars = [];
    int fullStars = rating.floor();
    bool hasHalfStar = (rating - fullStars) >= 0.5;
    for (int i = 0; i < fullStars; i++) {
      stars.add(const Icon(Icons.star, color: accentOrange, size: 16));
    }
    if (hasHalfStar) {
      stars.add(const Icon(Icons.star_half, color: accentOrange, size: 16));
    }
    int emptyStars = 5 - stars.length;
    for (int i = 0; i < emptyStars; i++) {
      stars.add(const Icon(Icons.star_border, color: Colors.grey, size: 16));
    }
    return Row(children: stars);
  }
}