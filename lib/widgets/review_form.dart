import 'package:flutter/material.dart';

import '../models/movie.dart';
import '../theme/app_colors.dart';
import 'rating_bar.dart';

class ReviewForm extends StatefulWidget {
  final List<Movie> movies;
  final int? selectedMovieId;
  final ValueChanged<int?> onMovieChanged;
  final void Function(int movieId, int rating, String text) onSubmit;

  const ReviewForm({
    super.key,
    required this.movies,
    required this.selectedMovieId,
    required this.onMovieChanged,
    required this.onSubmit,
  });

  @override
  State<ReviewForm> createState() => _ReviewFormState();
}

class _ReviewFormState extends State<ReviewForm> {
  final TextEditingController _textController = TextEditingController();
  int _rating = 4;
  String? _movieError;
  String? _textError;
  bool _sent = false;

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  String get _ratingCaption {
    switch (_rating) {
      case 5:
        return 'Sempurna!';
      case 4:
        return 'Bagus banget';
      case 3:
        return 'Lumayan';
      case 2:
        return 'Kurang';
      default:
        return 'Buruk';
    }
  }

  void _submit() {
    final text = _textController.text.trim();
    final movieId = widget.selectedMovieId;

    setState(() {
      _movieError = movieId == null ? 'Pilih film terlebih dahulu' : null;
      _textError = text.isEmpty ? 'Review tidak boleh kosong' : null;
    });

    if (movieId == null || text.isEmpty) return;

    widget.onSubmit(movieId, _rating, text);

    setState(() {
      _textController.clear();
      _rating = 4;
      _sent = true;
    });

    Future.delayed(const Duration(milliseconds: 2400), () {
      if (mounted) setState(() => _sent = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Pilih film',
            style: TextStyle(
              color: AppColors.textMuted,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: AppColors.surfaceHigh,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: _movieError == null
                    ? AppColors.outline
                    : Colors.redAccent,
              ),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<int>(
                value: widget.selectedMovieId,
                isExpanded: true,
                dropdownColor: AppColors.surfaceHigh,
                icon: const Icon(
                  Icons.keyboard_arrow_down,
                  color: AppColors.textMuted,
                ),
                hint: const Text(
                  'Film yang ingin kamu review',
                  style: TextStyle(color: AppColors.textMuted),
                ),
                style: const TextStyle(color: AppColors.text, fontSize: 15),
                items: widget.movies
                    .map(
                      (movie) => DropdownMenuItem<int>(
                        value: movie.id,
                        child: Text(movie.title),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() => _movieError = null);
                  widget.onMovieChanged(value);
                },
              ),
            ),
          ),
          if (_movieError != null) _ErrorText(_movieError!),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Rating kamu',
                      style: TextStyle(
                        color: AppColors.textMuted,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '$_rating.0 — $_ratingCaption',
                      style: const TextStyle(
                        color: AppColors.secondary,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              RatingBar(
                value: _rating,
                onChanged: (value) => setState(() => _rating = value),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'Review',
            style: TextStyle(
              color: AppColors.textMuted,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _textController,
            maxLines: 4,
            style: const TextStyle(color: AppColors.text),
            cursorColor: AppColors.primary,
            onChanged: (_) {
              if (_textError != null) setState(() => _textError = null);
            },
            decoration: InputDecoration(
              hintText: 'Tulis review kamu...',
              hintStyle: const TextStyle(color: AppColors.textMuted),
              filled: true,
              fillColor: AppColors.surfaceHigh,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: _textError == null
                      ? AppColors.outline
                      : Colors.redAccent,
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(
                  color: _textError == null
                      ? AppColors.outline
                      : Colors.redAccent,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: AppColors.primary),
              ),
            ),
          ),
          if (_textError != null) _ErrorText(_textError!),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton.icon(
              onPressed: _submit,
              icon: Icon(_sent ? Icons.check : Icons.movie_outlined),
              label: Text(_sent ? 'Review terkirim' : 'Kirim Review'),
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    _sent ? const Color(0xFF39865A) : AppColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                textStyle: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ErrorText extends StatelessWidget {
  final String message;

  const _ErrorText(this.message);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 6, left: 4),
      child: Text(
        message,
        style: const TextStyle(color: Colors.redAccent, fontSize: 12),
      ),
    );
  }
}
