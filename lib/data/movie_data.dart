import '../models/movie.dart';
import '../models/review.dart';

const List<String> genreList = [
  'Semua',
  'Aksi',
  'Drama',
  'Komedi',
  'Horor',
  'Sci-Fi',
  'Romantis',
];

String _img(String id) =>
    'https://images.unsplash.com/photo-$id?auto=format&fit=crop&w=600&q=82';

final List<Movie> movieList = [
  Movie(
    id: 1,
    title: 'Midnight Station',
    year: '2024',
    genres: ['Misteri', 'Drama'],
    rating: 8.7,
    synopsis:
        'Seorang penjaga malam menemukan rahasia yang tersembunyi di peron terakhir.',
    imageUrl: _img('1572283046480-e990be92d301'),
  ),
  Movie(
    id: 2,
    title: 'Senja di Jakarta',
    year: '2023',
    genres: ['Drama'],
    rating: 8.5,
    synopsis:
        'Kisah sederhana tentang pertemuan dan perpisahan di bawah langit senja ibu kota.',
    imageUrl: _img('1648655913393-8cce93fc2a96'),
  ),
  Movie(
    id: 3,
    title: 'Neon City',
    year: '2023',
    genres: ['Aksi', 'Sci-Fi'],
    rating: 8.4,
    synopsis:
        'Detektif muda berpacu dengan waktu di kota futuristik yang tak pernah tidur.',
    imageUrl: _img('1678140156938-3edd46de86ef'),
  ),
  Movie(
    id: 4,
    title: 'Eclipse Run',
    year: '2024',
    genres: ['Sci-Fi'],
    rating: 8.2,
    synopsis:
        'Sekelompok pelari antariksa berlomba melintasi gerhana terakhir sebelum gerbang tertutup.',
    imageUrl: _img('1633885274919-04b5af171f8c'),
  ),
  Movie(
    id: 5,
    title: 'We Were Strangers',
    year: '2024',
    genres: ['Drama', 'Romantis'],
    rating: 8.1,
    synopsis:
        'Dua orang asing bertemu kembali dan mengurai kisah yang pernah terlewat.',
    imageUrl: _img('1634714592252-b712ec984be0'),
  ),
  Movie(
    id: 6,
    title: 'Lorong Terakhir',
    year: '2022',
    genres: ['Horor'],
    rating: 8.0,
    synopsis:
        'Penghuni baru apartemen tua mulai mendengar langkah kaki dari lorong yang sudah ditutup.',
    imageUrl: _img('1646342170606-adc0892084d1'),
  ),
  Movie(
    id: 7,
    title: 'Afterlight',
    year: '2023',
    genres: ['Thriller', 'Aksi'],
    rating: 7.9,
    synopsis:
        'Mantan agen kembali bertugas setelah cahaya terakhir di kota mendadak padam.',
    imageUrl: _img('1614201842267-206a09286c3b'),
  ),
  Movie(
    id: 8,
    title: 'Warung Tawa',
    year: '2022',
    genres: ['Komedi'],
    rating: 7.6,
    synopsis:
        'Tiga sahabat membuka warung kopi dan menghadapi kekacauan sehari-hari.',
  ),
  Movie(
    id: 9,
    title: 'Kantor Kacau',
    year: '2021',
    genres: ['Komedi', 'Romantis'],
    rating: 7.3,
    synopsis:
        'Karyawan baru salah masuk ruangan dan tanpa sengaja menjadi kepala divisi.',
  ),
];

final List<Review> initialReviews = [
  const Review(
    name: 'Nadia Aulia',
    movieTitle: 'Senja di Jakarta',
    rating: 5.0,
    text:
        'Visual Jakarta malamnya cantik banget. Ceritanya sederhana, tapi terasa hangat dan dekat.',
    date: 'Hari ini, 14:20',
  ),
  const Review(
    name: 'Raka D.',
    movieTitle: 'Midnight Station',
    rating: 4.5,
    text:
        'Plot twist-nya rapi dan atmosfer stasiunnya bikin tegang dari awal sampai akhir.',
    date: 'Kemarin, 21:45',
  ),
];
