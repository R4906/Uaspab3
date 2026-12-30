# CineMate - Aplikasi Review dan Rekomendasi Film

Aplikasi Flutter satu screen untuk menelusuri film, memfilter berdasarkan genre,
menyimpan favorit, dan menulis review.

## Fitur
- Pencarian film secara real-time
- Filter genre (Semua, Aksi, Drama, Komedi, Horor, Sci-Fi, Romantis)
- Rekomendasi film (diurutkan berdasarkan rating tertinggi) dan daftar Film Populer
- Tombol "Lihat semua" / "Ringkas" pada tiap bagian
- Favorit (ikon hati) dengan badge jumlah di menu Favorit
- Form review: pilih film, rating bintang 1-5, isi review, validasi, lalu tampil di "Review Terbaru"
- Bottom navigation: Home, Search (fokus ke kolom cari), Favorit (hanya film favorit), Profil

## Widget yang digunakan
Scaffold, AppBar, ListView, Column, Row, Stack, Container, Padding, SizedBox, Text, Icon,
Image.network, ClipRRect, TextField, ChoiceChip, DropdownButton, ElevatedButton.icon,
GestureDetector, InkWell, IconButton, TextButton, CircleAvatar, Badge,
BottomNavigationBar, SnackBar, ModalBottomSheet.

## Struktur folder
```
lib/
  main.dart
  theme/app_colors.dart
  models/        movie.dart, review.dart
  data/          movie_data.dart
  screens/       home_screen.dart
  widgets/       movie_poster, rating_badge, section_header, search_field,
                 genre_chips, recommendation_card, popular_card, rating_bar,
                 review_form, review_item, bottom_nav
```

## Cara menjalankan
1. Buat project Flutter baru di VS Code (View > Command Palette > Flutter: New Project),
   atau pakai project yang sudah ada.
2. Hapus isi folder `lib/` bawaan, lalu salin folder `lib/` dari project ini.
   (Tidak ada package tambahan, `pubspec.yaml` bawaan sudah cukup.)
3. Hapus atau sesuaikan `test/widget_test.dart` bawaan karena merujuk ke counter app.
4. Jalankan `flutter pub get`, lalu `flutter run`.

Poster film dimuat dari internet (Unsplash). Untuk build release Android, tambahkan
`<uses-permission android:name="android.permission.INTERNET"/>` di
`android/app/src/main/AndroidManifest.xml`. Jika offline, poster diganti gambar pengganti otomatis.
