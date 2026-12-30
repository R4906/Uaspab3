import 'package:flutter/material.dart';

import '../models/movie.dart';
import '../theme/app_colors.dart';

class MoviePoster extends StatelessWidget {
  final Movie movie;
  final double? width;
  final double? height;
  final double radius;

  const MoviePoster({
    super.key,
    required this.movie,
    this.width,
    this.height,
    this.radius = 16,
  });

  static const List<List<Color>> _gradients = [
    [Color(0xFF5C4038), Color(0xFF251F1D)],
    [Color(0xFF4890AD), Color(0xFF244D65)],
    [Color(0xFFA272D8), Color(0xFF513176)],
    [Color(0xFF39865A), Color(0xFF1B3D2A)],
    [Color(0xFFB23A48), Color(0xFF4A1820)],
  ];

  Widget _fallback() {
    final colors = _gradients[movie.id % _gradients.length];
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: colors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: const Center(
        child: Icon(Icons.movie_outlined, color: Colors.white70, size: 32),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final url = movie.imageUrl;
    Widget image;
    if (url == null) {
      image = _fallback();
    } else if (url.startsWith('http')) {
      image = Image.network(url,
          width: width,
          height: height,
          fit: BoxFit.cover,
          errorBuilder: (c, e, s) => _fallback());
    } else {
      image = Image.asset(url, width: width, height: height, fit: BoxFit.cover,
          errorBuilder: (c, e, s) {
        debugPrint('GAGAL MUAT: $e');
        return _fallback();
      });
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: image,
    );
  }
}
