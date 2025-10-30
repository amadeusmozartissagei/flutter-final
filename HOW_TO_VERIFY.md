# 🔍 Cara Verifikasi Submission

Panduan lengkap untuk memverifikasi bahwa aplikasi memenuhi semua kriteria submission.

## 📋 Pre-requisites

Pastikan Flutter sudah terinstall:
```bash
flutter doctor
```

## 🚀 Langkah Setup

### 1. Install Dependencies
```bash
cd /home/pratama/SelfProject/Dicoding/flutter-final
flutter pub get
```

### 2. Jalankan Aplikasi
```bash
# Untuk Android/iOS emulator
flutter run

# Untuk Web
flutter run -d chrome

# Untuk Desktop
flutter run -d linux   # atau macos, windows
```

## ✅ Checklist Verifikasi

### 1. Stateless Widget ✅

**Lokasi untuk dicek:**

**File: `lib/widgets/book_card.dart`**
```dart
class BookCard extends StatelessWidget {
  // Menampilkan Row dan Column
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Container(
        child: Row(  // ← ROW
          children: [
            _buildBookCover(),
            Expanded(
              child: Column(  // ← COLUMN
                children: [...],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

**Cara Test:**
1. Buka file `lib/widgets/book_card.dart`
2. Cari line 7: `class BookCard extends StatelessWidget`
3. Verifikasi ada Row (line 31) dan Column (line 40)

**Files lain yang menggunakan Stateless:**
- `lib/widgets/category_chip.dart` - Line 6
- `lib/widgets/search_bar_widget.dart` - Line 6  
- `lib/pages/detail_page.dart` - Line 6

---

### 2. Stateful Widget ✅

**Lokasi untuk dicek:**

**File: `lib/pages/home_page.dart`**
```dart
class HomePage extends StatefulWidget {  // ← STATEFUL
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // State variables
  final TextEditingController _searchController = ...;
  final Set<String> _favoriteBookIds = {};
  List<Book> _filteredBooks = [];
  String _selectedCategory = 'All';
  
  @override
  Widget build(BuildContext context) {
    // Build UI dengan state
  }
}
```

**Cara Test:**
1. Buka file `lib/pages/home_page.dart`
2. Cari line 11: `class HomePage extends StatefulWidget`
3. Cari line 18: `class _HomePageState extends State<HomePage>`
4. Verifikasi ada state management untuk:
   - Search (line 19)
   - Favorites (line 20)
   - Filtered books (line 22-23)
   - Selected category (line 24)

**Test Runtime:**
1. Jalankan aplikasi
2. Ketik di search bar → State berubah, list ter-filter
3. Klik category chip → State berubah, filter berubah
4. Klik favorite icon → State berubah, counter bertambah

---

### 3. Minimal 2 Halaman + Navigation ✅

**Halaman 1: Home Page**
- File: `lib/pages/home_page.dart`
- Route: `/` (default)

**Halaman 2: Detail Page**
- File: `lib/pages/detail_page.dart`
- Route: `/detail` (push)

**Navigation Implementation:**
```dart
// File: lib/pages/home_page.dart - Line 73-78
void _navigateToDetail(Book book) {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => DetailPage(book: book),
    ),
  );
}
```

**Cara Test:**
1. Jalankan aplikasi → Muncul Home Page
2. Tap salah satu book card
3. Aplikasi berpindah ke Detail Page (ada animasi slide)
4. Tap tombol back (←) di AppBar
5. Kembali ke Home Page

**Visual Verification:**
- Home Page: List of books dengan search bar
- Detail Page: Large cover dengan info lengkap
- Transisi smooth antar halaman

---

### 4. Tidak Ada Overflow (Responsive) ✅

**Implementasi Anti-Overflow:**

**1. SafeArea**
```dart
// lib/pages/home_page.dart - Line 89
Scaffold(
  body: SafeArea(  // ← Prevents overflow at notch/system UI
    child: CustomScrollView(...)
  )
)
```

**2. Scrollable Content**
```dart
// CustomScrollView dengan Slivers untuk smooth scrolling
CustomScrollView(
  slivers: [
    _buildAppBar(),
    _buildSearchBar(),
    _buildCategoryFilter(),
    _buildBookList(),
  ],
)
```

**3. Text Overflow Handling**
```dart
// lib/widgets/book_card.dart - Line 66-76
Text(
  book.title,
  maxLines: 2,  // ← Max 2 lines
  overflow: TextOverflow.ellipsis,  // ← Show ... if too long
)

// Line 92-98
Text(
  book.description,
  maxLines: 3,
  overflow: TextOverflow.ellipsis,
)
```

**4. Flexible Layout**
```dart
// lib/widgets/book_card.dart - Line 37-55
Row(
  children: [
    _buildBookCover(),  // Fixed width
    Expanded(  // ← Takes remaining space
      child: Padding(...)
    ),
  ],
)
```

**Cara Test:**

**Test 1: Scroll**
1. Jalankan aplikasi
2. Scroll ke bawah → Smooth, tidak ada overflow
3. Scroll ke atas → Smooth

**Test 2: Long Text**
1. Lihat book card
2. Title panjang → Terpotong dengan ellipsis (...)
3. Description → Max 3 lines dengan ellipsis

**Test 3: Different Screen Sizes** (jika run di web)
```bash
flutter run -d chrome
```
1. Resize browser window
2. Make it narrow → Content adjusts, no horizontal scroll
3. Make it wide → Content stays centered, no overflow

**Test 4: Rotation** (jika di emulator)
1. Rotate device dari portrait ke landscape
2. Semua content tetap terlihat
3. Tidak ada red overflow indicator

**Visual Check:**
- ✅ Tidak ada garis kuning/merah overflow
- ✅ Semua text terbaca
- ✅ Tidak ada content terpotong
- ✅ Scroll smooth tanpa lag

---

## 🧪 Complete Testing Procedure

### Setup
```bash
# 1. Clean project
flutter clean

# 2. Get dependencies
flutter pub get

# 3. Run app
flutter run
```

### Test Sequence

#### Test 1: Stateless Widgets
1. ✅ Buka app → Lihat book cards (BookCard - Stateless)
2. ✅ Lihat category chips (CategoryChip - Stateless)  
3. ✅ Lihat search bar (SearchBarWidget - Stateless)
4. ✅ Tap buku → Lihat detail page (DetailPage - Stateless)

#### Test 2: Stateful Widget
1. ✅ Ketik di search bar → List berubah (state update)
2. ✅ Tap category → Filter berubah (state update)
3. ✅ Tap favorite → Counter bertambah (state update)
4. ✅ Clear search → List kembali penuh (state update)

#### Test 3: Navigation
1. ✅ Dari Home → Tap book → Masuk Detail Page
2. ✅ Dari Detail → Tap back → Kembali ke Home Page
3. ✅ Test dengan beberapa buku berbeda

#### Test 4: No Overflow
1. ✅ Scroll halaman penuh (atas-bawah)
2. ✅ Lihat semua text (tidak ada overflow)
3. ✅ Resize window web (jika applicable)
4. ✅ Rotate device (jika applicable)

#### Test 5: Features
1. ✅ Search: "Atomic" → Show Atomic Habits
2. ✅ Filter: "Fiction" → Show only Fiction books
3. ✅ Favorite: Tap heart 3x → Counter = 3
4. ✅ Favorite dialog: Tap badge → Show favorite list
5. ✅ Combined: Search + Filter together
6. ✅ Empty: Search "xyz" → Show "No books found"

---

## 📸 Screenshot Checklist

Ambil screenshot untuk submission:

1. **Home Page** - Full view dengan book list
2. **Search Active** - Dengan hasil pencarian
3. **Category Filter** - Filter aktif
4. **Detail Page** - Halaman detail buku
5. **Favorites** - Dialog favorites
6. **Empty State** - No results found

---

## 🏗️ Build Verification

### Android
```bash
flutter build apk --release
# APK akan ada di: build/app/outputs/flutter-apk/app-release.apk
```

### iOS (jika di Mac)
```bash
flutter build ios --release
```

### Web
```bash
flutter build web --release
# Output di: build/web/
```

---

## 📊 Code Quality Check

### Check Linter
```bash
flutter analyze
```

**Expected Output:**
```
Analyzing flutter-final...
No issues found!
```

### Format Code
```bash
flutter format lib/
```

---

## ✅ Final Checklist Before Submission

- [ ] `flutter pub get` berhasil
- [ ] `flutter analyze` tidak ada error
- [ ] `flutter run` berjalan tanpa crash
- [ ] Semua test manual passed
- [ ] Screenshot sudah diambil
- [ ] README.md lengkap
- [ ] Tidak ada hardcoded path
- [ ] .gitignore sudah ada
- [ ] Code clean dan terdokumentasi

---

## 🎯 Expected Results

### Success Indicators

1. **App Runs** ✅
   - No compilation errors
   - No runtime crashes
   - Smooth performance

2. **All Features Work** ✅
   - Search filters correctly
   - Category filter works
   - Favorites system works
   - Navigation smooth

3. **No Visual Issues** ✅
   - No overflow warnings
   - No broken layouts
   - Text readable
   - Colors consistent

4. **Code Quality** ✅
   - No analyzer warnings
   - Clean structure
   - Well documented
   - Follows Flutter best practices

---

## 🆘 Troubleshooting

### Issue: Flutter not found
```bash
# Install Flutter
# Follow: https://docs.flutter.dev/get-started/install
```

### Issue: Dependencies error
```bash
flutter clean
flutter pub get
```

### Issue: Build errors
```bash
flutter clean
flutter pub get
flutter pub upgrade
```

### Issue: Emulator not detected
```bash
# Check devices
flutter devices

# Start emulator first, then run
flutter run
```

---

## 📝 Notes

- Project structure organized dengan baik
- Semua file sudah ada dan lengkap
- Tidak ada dependencies eksternal yang berlebihan
- Code mengikuti Flutter best practices
- Dokumentasi lengkap dan jelas

**Status:** ✅ **READY FOR SUBMISSION**

