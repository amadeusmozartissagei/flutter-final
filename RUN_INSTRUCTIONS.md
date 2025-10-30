# 🚀 Running Book Library App

## ✅ Setup Complete!

Flutter sudah terinstall dan project sudah di-configure untuk Linux dan Web.

## 🎯 Cara Menjalankan

### Option 1: Linux Desktop (Recommended untuk WSL2)

```bash
cd /home/pratama/SelfProject/Dicoding/flutter-final
flutter run -d linux
```

App akan compile dan running di Linux desktop window.

### Option 2: Web (jika punya Chrome di Windows)

```bash
# Set Chrome executable path
export CHROME_EXECUTABLE="/mnt/c/Program Files/Google/Chrome/Application/chrome.exe"

# Run
flutter run -d web-server
```

Atau buka browser manual ke: `http://localhost:xxxx` (port akan muncul di output)

## 📱 Available Devices

Berdasarkan flutter doctor, Anda punya:
- ✅ **Linux desktop** - Ready to use!
- ❌ Chrome - Perlu setup executable path
- ❌ Android - Perlu Android SDK

## ⏱️ First Run

**First compile akan lama (2-5 menit)** karena:
- Build debug mode
- Download dependencies
- Compile C++ code untuk Linux

**Subsequent runs akan cepat** (10-30 detik).

## 🎨 What to Expect

Setelah compile selesai, window akan muncul dengan:
- 📚 **Book Library** title di top
- 🔍 **Search bar** untuk cari buku
- 🏷️ **Category chips** untuk filter
- 📖 **10 buku** dalam beautiful cards
- ❤️ **Favorite button** dengan counter

## 🧪 Testing the App

1. **Search**: Ketik "Atomic" → Should show "Atomic Habits"
2. **Filter**: Click "Fiction" chip → Shows only fiction books
3. **Favorite**: Click ❤️ icon → Counter increases
4. **Navigation**: Click any book → Opens detail page
5. **Back**: Click back arrow → Returns to home

## 📊 Current Status

```
✅ Flutter installed: 3.35.7
✅ Dependencies downloaded
✅ Linux platform configured
✅ Web platform configured
✅ App is RUNNING in background
```

## 🐛 Troubleshooting

### App tidak muncul?

Check output di terminal untuk errors.

### Compile error?

```bash
flutter clean
flutter pub get
flutter run -d linux
```

### Want to stop the app?

```bash
# Press 'q' in the terminal
# Or press Ctrl+C
```

### Want to rebuild?

```bash
# Press 'R' for hot restart (while app running)
# Or press 'r' for hot reload
```

## 🎯 For Submission

Untuk submission Dicoding:

1. **Screenshot**: Ambil screenshot app yang running
2. **Demo Video** (optional): Record screen saat pakai app
3. **Source Code**: Zip folder `lib/` 
4. **APK/Build** (optional): Run `flutter build linux`

## 📦 Build untuk Production

```bash
# Build Linux release
flutter build linux --release

# Output di: build/linux/x64/release/bundle/
```

## 🎉 Success Indicators

App berhasil jika:
- ✅ Window muncul dengan UI Book Library
- ✅ Bisa scroll list buku
- ✅ Search bar functional
- ✅ Category filter works
- ✅ Bisa click buku dan masuk detail page
- ✅ Navigation smooth
- ✅ Tidak ada error di console

## 💡 Pro Tips

1. **Hot Reload** - Press 'r' untuk reload changes
2. **Hot Restart** - Press 'R' untuk restart app
3. **DevTools** - Open untuk debug dan inspect
4. **Logs** - Check terminal untuk debug messages

## 📝 Notes

- App currently running in **debug mode** (slower but with debug tools)
- For production, use `flutter run --release` atau `flutter build`
- Favorites tidak persisten (hilang saat restart app)
- Data buku adalah hardcoded sample data

---

**Selamat! App Anda sudah running! 🎉**

Check terminal output untuk melihat progress compile dan app status.

