# Book Library App

Aplikasi Flutter untuk mengelola dan menjelajahi koleksi buku dengan tampilan yang menarik dan modern.

## 📱 Screenshot

<img src="assets/images/screenshot.png" alt="App Screenshot" width="300"/>

## ✨ Fitur

- 📚 Menampilkan daftar buku dengan informasi lengkap
- 🔍 Pencarian buku berdasarkan judul atau penulis
- 🏷️ Filter berdasarkan kategori
- ❤️ Fitur favorit untuk menyimpan buku kesukaan
- 📖 Halaman detail buku dengan informasi lengkap
- 🎨 UI yang menarik dan responsif
- 🚀 Performa optimal dengan widget yang efisien

## 🎯 Kriteria Submission

✅ **Stateless Widget**: Digunakan untuk komponen UI seperti:
- `BookCard` - Menampilkan card buku
- `CategoryChip` - Chip untuk filter kategori
- `SearchBarWidget` - Widget pencarian
- `DetailPage` - Halaman detail (sebagian)

✅ **Stateful Widget**: Digunakan untuk:
- `HomePage` - Mengelola state pencarian, filter, dan favorit
- Input handling dan state management aplikasi

✅ **Navigation**: Implementasi navigasi antar halaman:
- Home Page → Detail Page
- Navigator push/pop untuk transisi halaman

✅ **Responsive Design**: 
- Tidak ada overflow pada berbagai ukuran layar
- Menggunakan Flexible, Expanded, dan SingleChildScrollView
- Mendukung berbagai ukuran perangkat mobile

## 🛠️ Teknologi

- **Flutter**: Framework utama
- **Dart**: Bahasa pemrograman
- **Google Fonts**: Typography yang indah
- **Material Design 3**: Design system modern

## 📦 Struktur Proyek

```
lib/
├── main.dart                 # Entry point aplikasi
├── models/
│   └── book.dart            # Model data Book
├── pages/
│   ├── home_page.dart       # Halaman utama (Stateful)
│   └── detail_page.dart     # Halaman detail (Stateless)
├── widgets/
│   ├── book_card.dart       # Widget card buku (Stateless)
│   ├── category_chip.dart   # Widget chip kategori (Stateless)
│   └── search_bar_widget.dart # Widget search bar (Stateless)
└── utils/
    ├── constants.dart       # Konstanta aplikasi
    └── book_data.dart       # Data sample buku
```

## 🚀 Cara Menjalankan

1. Pastikan Flutter sudah terinstall:
```bash
flutter --version
```

2. Clone repository:
```bash
git clone <repository-url>
cd flutter-final
```

3. Install dependencies:
```bash
flutter pub get
```

4. Jalankan aplikasi:
```bash
flutter run
```

## 📱 Build untuk Production

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

### Web
```bash
flutter build web --release
```

## 🎨 Design Principles

- **Clean Architecture**: Pemisahan logic dan UI
- **Reusable Components**: Widget yang dapat digunakan kembali
- **Single Responsibility**: Setiap widget memiliki tanggung jawab tunggal
- **Responsive Design**: Mendukung berbagai ukuran layar
- **Material Design**: Mengikuti prinsip Material Design 3

## 📝 Catatan

- Aplikasi menggunakan data statis (hardcoded) untuk demo
- Fitur favorit disimpan dalam state lokal (tidak persisten)
- Desain UI terinspirasi dari modern book apps

## 👨‍💻 Developer

Dibuat dengan ❤️ untuk submission Dicoding Flutter Final Project

## 📄 License

MIT License - Bebas digunakan untuk pembelajaran

