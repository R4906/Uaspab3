import 'package:flutter/material.dart';

import '../data/movie_data.dart';
import '../models/movie.dart';
import '../models/review.dart';
import '../theme/app_colors.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/genre_chips.dart';
import '../widgets/popular_card.dart';
import '../widgets/recommendation_card.dart';
import '../widgets/review_form.dart';
import '../widgets/review_item.dart';
import '../widgets/search_field.dart';
import '../widgets/section_header.dart';

class HomeScreen extends StatefulWidget {
  final String userName;
  final VoidCallback onLogout;

  const HomeScreen({
    super.key,
    required this.userName,
    required this.onLogout,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String get _userName => widget.userName;

  final TextEditingController _searchController = TextEditingController();
  final FocusNode _searchFocus = FocusNode();
  final ScrollController _scrollController = ScrollController();

  String _query = '';
  String _genre = 'Semua';
  int _navIndex = 0;
  int? _selectedMovieId;
  bool _showAllRecommendations = false;
  bool _showAllPopular = false;

  final Set<int> _favorites = {};
  final List<Review> _reviews = List.of(initialReviews);

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocus.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  // ---------- Data ----------

  List<Movie> get _filteredMovies {
    final keyword = _query.trim().toLowerCase();
    return movieList.where((movie) {
      final matchGenre = _genre == 'Semua' || movie.genres.contains(_genre);
      final matchQuery =
          keyword.isEmpty || movie.title.toLowerCase().contains(keyword);
      final matchFavorite = _navIndex != 2 || _favorites.contains(movie.id);
      return matchGenre && matchQuery && matchFavorite;
    }).toList();
  }

  List<Movie> get _recommendedMovies {
    final sorted = _filteredMovies
      ..sort((a, b) => b.rating.compareTo(a.rating));
    return _showAllRecommendations ? sorted : sorted.take(4).toList();
  }

  List<Movie> get _popularMovies {
    final list = _filteredMovies;
    return _showAllPopular ? list : list.take(3).toList();
  }

  // ---------- Actions ----------

  void _scrollToTop() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  void _focusSearch() {
    setState(() => _navIndex = 1);
    _scrollToTop();
    _searchFocus.requestFocus();
  }

  void _onNavTap(int index) {
    if (index == 3) {
      _showProfile();
      return;
    }
    setState(() => _navIndex = index);
    _scrollToTop();
    if (index == 1) {
      _searchFocus.requestFocus();
    } else {
      _searchFocus.unfocus();
    }
  }

  void _selectMovie(Movie movie) {
    setState(() => _selectedMovieId = movie.id);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('"${movie.title}" dipilih untuk ditulis review-nya'),
          duration: const Duration(seconds: 2),
        ),
      );
  }

  void _toggleFavorite(Movie movie) {
    final added = !_favorites.contains(movie.id);
    setState(() {
      if (added) {
        _favorites.add(movie.id);
      } else {
        _favorites.remove(movie.id);
      }
    });
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            added
                ? '"${movie.title}" ditambahkan ke favorit'
                : '"${movie.title}" dihapus dari favorit',
          ),
          duration: const Duration(seconds: 1),
        ),
      );
  }

  String _formatNow() {
    final now = TimeOfDay.now();
    final hour = now.hour.toString().padLeft(2, '0');
    final minute = now.minute.toString().padLeft(2, '0');
    return 'Hari ini, $hour:$minute';
  }

  void _submitReview(int movieId, int rating, String text) {
    final movie = movieList.firstWhere((m) => m.id == movieId);
    setState(() {
      _reviews.insert(
        0,
        Review(
          name: _userName,
          movieTitle: movie.title,
          rating: rating.toDouble(),
          text: text,
          date: _formatNow(),
        ),
      );
      _selectedMovieId = null;
    });
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Review berhasil dikirim!')),
      );
  }

  void _showProfile() {
    final myReviews = _reviews.where((r) => r.name == _userName).length;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 32,
                backgroundColor: AppColors.primary,
                child: Text(
                  _userName[0].toUpperCase(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                _userName,
                style: const TextStyle(
                  color: AppColors.text,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _ProfileStat(label: 'Favorit', value: _favorites.length),
                  _ProfileStat(label: 'Review kamu', value: myReviews),
                ],
              ),
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                  widget.onLogout();
                },
                icon: const Icon(Icons.logout),
                label: const Text('Keluar'),
              ),
            ],
          ),
        );
      },
    );
  }

  // ---------- UI ----------

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      titleSpacing: 16,
      title: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.movie_outlined, size: 18),
          ),
          const SizedBox(width: 8),
          const Text(
            'Cine',
            style: TextStyle(
              color: AppColors.text,
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
          const Text(
            'Mate',
            style: TextStyle(
              color: AppColors.primary,
              fontSize: 22,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.search),
          tooltip: 'Buka pencarian',
          onPressed: _focusSearch,
        ),
        Padding(
          padding: const EdgeInsets.only(right: 16, left: 4),
          child: GestureDetector(
            onTap: _showProfile,
            child: CircleAvatar(
              radius: 17,
              backgroundColor: const Color(0xFF5C4038),
              child: Text(
                _userName[0].toUpperCase(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _emptyMessage(String message) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Center(
        child: Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(color: AppColors.textMuted),
        ),
      ),
    );
  }

  String get _emptyText => _navIndex == 2
      ? 'Belum ada film favorit.\nTekan ikon hati pada kartu film.'
      : 'Film tidak ditemukan.';

  @override
  Widget build(BuildContext context) {
    final recommended = _recommendedMovies;
    final popular = _popularMovies;

    return Scaffold(
      appBar: _buildAppBar(),
      body: ListView(
        controller: _scrollController,
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          SearchField(
            controller: _searchController,
            focusNode: _searchFocus,
            onChanged: (value) => setState(() => _query = value),
          ),
          const SizedBox(height: 14),
          GenreChips(
            genres: genreList,
            selected: _genre,
            onSelected: (genre) => setState(() => _genre = genre),
          ),
          const SizedBox(height: 24),
          SectionHeader(
            title: _navIndex == 2 ? 'Favorit Kamu' : 'Rekomendasi untuk Kamu',
            actionLabel: _showAllRecommendations ? 'Ringkas' : 'Lihat semua',
            onAction: () => setState(
              () => _showAllRecommendations = !_showAllRecommendations,
            ),
          ),
          const SizedBox(height: 12),
          if (recommended.isEmpty)
            _emptyMessage(_emptyText)
          else
            SizedBox(
              height: 236,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: recommended.length,
                separatorBuilder: (context, index) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final movie = recommended[index];
                  return RecommendationCard(
                    movie: movie,
                    isSelected: movie.id == _selectedMovieId,
                    onTap: () => _selectMovie(movie),
                  );
                },
              ),
            ),
          const SizedBox(height: 24),
          SectionHeader(
            title: 'Film Populer',
            actionLabel: _showAllPopular ? 'Ringkas' : 'Lihat semua',
            onAction: () => setState(() => _showAllPopular = !_showAllPopular),
          ),
          const SizedBox(height: 12),
          if (popular.isEmpty)
            _emptyMessage(_emptyText)
          else
            ...popular.map(
              (movie) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: PopularCard(
                  movie: movie,
                  isFavorite: _favorites.contains(movie.id),
                  isSelected: movie.id == _selectedMovieId,
                  onTap: () => _selectMovie(movie),
                  onToggleFavorite: () => _toggleFavorite(movie),
                ),
              ),
            ),
          const SizedBox(height: 12),
          const SectionHeader(title: 'Tulis Review'),
          const SizedBox(height: 12),
          ReviewForm(
            movies: movieList,
            selectedMovieId: _selectedMovieId,
            onMovieChanged: (id) => setState(() => _selectedMovieId = id),
            onSubmit: _submitReview,
          ),
          const SizedBox(height: 24),
          const SectionHeader(title: 'Review Terbaru'),
          const SizedBox(height: 12),
          ..._reviews.map(
            (review) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: ReviewItem(review: review),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNav(
        currentIndex: _navIndex,
        favoriteCount: _favorites.length,
        onTap: _onNavTap,
      ),
    );
  }
}

class _ProfileStat extends StatelessWidget {
  final String label;
  final int value;

  const _ProfileStat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '$value',
          style: const TextStyle(
            color: AppColors.primary,
            fontSize: 22,
            fontWeight: FontWeight.w800,
          ),
        ),
        Text(
          label,
          style: const TextStyle(color: AppColors.textMuted, fontSize: 12),
        ),
      ],
    );
  }
}
