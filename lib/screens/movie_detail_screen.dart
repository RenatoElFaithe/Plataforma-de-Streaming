// lib/screens/movie_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:palette_generator/palette_generator.dart';
import 'package:streaming_app/screens/movies_screen.dart'; 
import 'package:streaming_app/screens/video_player_screen.dart'; 

const Color accentOrange = Color.fromARGB(255, 255, 68, 0);

// --- MODELO DE DATOS DE ACTOR / DATOS DE ACTORES (sin cambios) ---
class Actor {
  final String name;
  final String imagePath;
  Actor({required this.name, required this.imagePath});
}
final List<Actor> mainActors = [
  Actor(
    name: "Vin Diesel",
    imagePath: "assets/images/vin_diesel.jpg",
  ),
  Actor(
    name: "Jason Momoa",
    imagePath: "assets/images/jason_momoa.jpg",
  ),
  Actor(
    name: "Michelle Rodriguez",
    imagePath: "assets/images/michelle_rodriguez.jpg",
  ),
  Actor(
    name: "John Cena",
    imagePath: "assets/images/john_cena.jpg",
  ),
];
// --- FIN DE DATOS ---

class MovieDetailScreen extends StatefulWidget {
  final Movie movie;
  const MovieDetailScreen({super.key, required this.movie});
  @override
  State<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  Color _dominantColor = Colors.black;
  Color _arrowColor = Colors.white; 
  
  // Función de navegación actualizada para elegir el tráiler
  void _goToPlayer(BuildContext context) {
    // --- LÓGICA DE SELECCIÓN DE TRÁILER CORREGIDA ---
    String trailerPath;
    
    // Asignamos el tráiler según el título
    if (widget.movie.title == "Fast & Furious 7") {
      trailerPath = 'assets/videos/final_trailer_fastx.mp4';
    } else if (widget.movie.title == "Fast & Furious X") {
      trailerPath = 'assets/videos/fastx_trailer.mp4';
    } else {
      // Si no es ninguna de las dos, usamos un tráiler general de R&F
      trailerPath = 'assets/videos/fastx_trailer.mp4';
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => VideoPlayerScreen(
          videoAssetPath: trailerPath, 
          title: widget.movie.title,
        ),
      ),
    );
  }
  // --- FIN LÓGICA ---

  @override
  void initState() {
    super.initState();
    _updatePalette();
  }

  Future<void> _updatePalette() async {
    final PaletteGenerator paletteGenerator = await PaletteGenerator.fromImageProvider(
      AssetImage(widget.movie.posterPath),
      maximumColorCount: 20,
    );

    final dominant = paletteGenerator.dominantColor?.color ??
                     paletteGenerator.vibrantColor?.color ??
                     paletteGenerator.lightVibrantColor?.color ??
                     Colors.grey.shade900;
    
    final arrow = (ThemeData.estimateBrightnessForColor(dominant) == Brightness.dark)
        ? Colors.white
        : Colors.black;

    setState(() {
      _dominantColor = dominant;
      _arrowColor = arrow;
    });
  }

  Widget _buildStarRating(double rating, {double size = 16}) {
    List<Widget> stars = [];
    int fullStars = rating.floor();
    bool hasHalfStar = (rating - fullStars) >= 0.5;

    for (int i = 0; i < fullStars; i++) {
      stars.add(Icon(Icons.star, color: accentOrange, size: size));
    }
    if (hasHalfStar) {
      stars.add(Icon(Icons.star_half, color: accentOrange, size: size));
    }
    int emptyStars = 5 - stars.length;
    for (int i = 0; i < emptyStars; i++) {
      stars.add(Icon(Icons.star_border, color: Colors.grey, size: size));
    }
    return Row(mainAxisSize: MainAxisSize.min, children: stars);
  }

  @override
  Widget build(BuildContext context) {
    final Color scaffoldBackgroundColor = Theme.of(context).scaffoldBackgroundColor;
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              decoration: const BoxDecoration(
                color: accentOrange,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.arrow_back_ios_new,
                color: _arrowColor,
                size: 20,
              ),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                _dominantColor,
                scaffoldBackgroundColor,
              ],
              stops: const [0.0, 0.6],
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset(
                    widget.movie.posterPath,
                    height: MediaQuery.of(context).size.height * 0.6,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  Positioned.fill(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.8),
                          ],
                          stops: const [0.6, 1.0],
                        ),
                      ),
                    ),
                  ),
                  // Botón de Play principal
                  IconButton(
                    onPressed: () => _goToPlayer(context),
                    icon: const Icon(Icons.play_circle_filled),
                    iconSize: 100,
                    color: Colors.white,
                  ),
                  Positioned(
                    bottom: 20,
                    left: 20,
                    right: 20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.movie.title,
                          style: const TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        Text(
                          "Chapter 4",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.white.withOpacity(0.8),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 8.0,
                      runSpacing: 4.0,
                      children: [
                        _buildGenreChip("Acción", isDarkMode: isDarkMode),
                        _buildGenreChip("Thriller", isDarkMode: isDarkMode),
                        _buildGenreChip("Crimen", isDarkMode: isDarkMode),
                        _buildGenreChip("EN", isDarkMode: isDarkMode),
                        _buildGenreChip("A", isDarkMode: isDarkMode),
                      ],
                    ),
                    const SizedBox(height: 15),
                    Row(
                      children: [
                        _buildStarRating(widget.movie.rating, size: 20),
                        const SizedBox(width: 10),
                        Text(
                          "${widget.movie.rating.toStringAsFixed(1)}/5",
                          style: const TextStyle(fontSize: 16),
                        ),
                        const SizedBox(width: 5),
                        Flexible(
                          child: Text(
                            " • 53.8k votes", 
                            style: const TextStyle(color: Colors.grey),
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ),
                        const Spacer(),
                        TextButton.icon(
                          onPressed: () => _goToPlayer(context),
                          icon: const Icon(Icons.play_circle_outline, color: accentOrange, size: 20),
                          label: const Text(
                            "Trailer",
                            style: TextStyle(color: accentOrange, fontSize: 14),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    const Text(
                      "Descripción",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: accentOrange,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      widget.movie.description,
                      style: TextStyle(
                        fontSize: 16,
                        color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.9),
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 20),

                    const Text(
                      "Actores Principales",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: accentOrange,
                      ),
                    ),
                    const SizedBox(height: 15),
                    SizedBox(
                      height: 130,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: mainActors.length,
                        itemBuilder: (context, index) {
                          return _buildActorAvatar(mainActors[index]);
                        },
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGenreChip(String label, {required bool isDarkMode}) {
    return Chip(
      label: Text(label),
      backgroundColor: isDarkMode 
          ? accentOrange.withOpacity(0.2)
          : accentOrange,
      labelStyle: TextStyle(
        color: isDarkMode ? accentOrange : Colors.white,
        fontWeight: FontWeight.bold,
      ),
      side: isDarkMode 
          ? const BorderSide(color: accentOrange, width: 1)
          : BorderSide.none,
    );
  }

  Widget _buildActorAvatar(Actor actor) {
    return Container(
      width: 90,
      margin: const EdgeInsets.only(right: 15),
      child: Column(
        children: [
          CircleAvatar(
            radius: 40,
            backgroundImage: AssetImage(actor.imagePath),
            backgroundColor: Colors.grey.shade800,
          ),
          const SizedBox(height: 8),
          Text(
            actor.name,
            style: const TextStyle(fontSize: 12),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}