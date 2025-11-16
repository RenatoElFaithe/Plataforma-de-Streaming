// lib/screens/video_player_screen.dart
import 'package:flutter/material.dart';
import 'package:chewie/chewie.dart';
import 'package:video_player/video_player.dart';

const Color accentOrange = Color.fromARGB(255, 255, 68, 0);

class VideoPlayerScreen extends StatefulWidget {
  // --- ¡CAMBIO CRÍTICO AQUÍ! ---
  // Ahora espera videoAssetPath
  final String videoAssetPath; 
  final String title;

  const VideoPlayerScreen({
    super.key,
    required this.videoAssetPath, 
    required this.title,
  });

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late VideoPlayerController _videoPlayerController;
  ChewieController? _chewieController;

  @override
  void initState() {
    super.initState();
    _initializePlayer();
  }

  // Inicializa el reproductor
  void _initializePlayer() async {
    // --- USA EL CONSTRUCTOR CORRECTO PARA ARCHIVOS LOCALES ---
    // Usamos .asset en lugar de .networkUrl
    _videoPlayerController = VideoPlayerController.asset(widget.videoAssetPath);
    // --- FIN DEL CAMBIO ---

    await _videoPlayerController.initialize();
    
    _chewieController = ChewieController(
      videoPlayerController: _videoPlayerController,
      autoPlay: true,
      looping: false,
      materialProgressColors: ChewieProgressColors(
        playedColor: accentOrange,
        handleColor: accentOrange,
        backgroundColor: Colors.grey,
        bufferedColor: Colors.white,
      ),
      aspectRatio: _videoPlayerController.value.aspectRatio,
    );

    setState(() {});
  }

  @override
  void dispose() {
    _videoPlayerController.dispose();
    _chewieController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: accentOrange, size: 28),
      ),
      body: Center(
        child: _chewieController != null && _chewieController!.videoPlayerController.value.isInitialized
            ? AspectRatio(
                aspectRatio: _chewieController!.aspectRatio ?? 16 / 9,
                child: Chewie(
                  controller: _chewieController!,
                ),
              )
            : const Center(
                child: CircularProgressIndicator(
                  color: accentOrange,
                ),
              ),
      ),
    );
  }
}