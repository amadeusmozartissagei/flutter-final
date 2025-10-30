# 🚀 Quick Start Guide

Panduan cepat untuk menjalankan aplikasi Book Library.

## ⚡ TL;DR (Too Long; Didn't Read)

```bash
cd /home/pratama/SelfProject/Dicoding/flutter-final
flutter pub get
flutter run
```

## 📋 Prerequisites

### 1. Install Flutter

Jika belum install Flutter:

**Linux/Mac:**
```bash
# Download Flutter SDK
git clone https://github.com/flutter/flutter.git -b stable
export PATH="$PATH:`pwd`/flutter/bin"

# Verify installation
flutter doctor
```

**Windows:**
Download dari: https://docs.flutter.dev/get-started/install/windows

### 2. Setup Device

**Option A: Android Emulator**
```bash
# Install Android Studio
# Create AVD (Android Virtual Device)
# Start emulator
flutter emulators --launch <emulator_id>
```

**Option B: Physical Device**
```bash
# Enable USB Debugging on your phone
# Connect via USB
# Verify: flutter devices
```

**Option C: Chrome (Web)**
```bash
flutter run -d chrome
```

## 🎯 Running the App

### Step 1: Navigate to Project
```bash
cd /home/pratama/SelfProject/Dicoding/flutter-final
```

### Step 2: Get Dependencies
```bash
flutter pub get
```

Expected output:
```
Running "flutter pub get" in flutter-final...
Resolving dependencies...
Got dependencies!
```

### Step 3: Check Devices
```bash
flutter devices
```

Should show available devices (emulator, physical device, or chrome).

### Step 4: Run App
```bash
# Run on first available device
flutter run

# Or specify device
flutter run -d chrome          # Web
flutter run -d emulator-5554   # Android Emulator
flutter run -d <device-id>     # Specific device
```

### Step 5: Hot Reload During Development
While app is running:
- Press `r` → Hot reload
- Press `R` → Hot restart
- Press `q` → Quit

## 🏗️ Building for Production

### Android APK
```bash
flutter build apk --release
```
Output: `build/app/outputs/flutter-apk/app-release.apk`

### Android App Bundle (for Play Store)
```bash
flutter build appbundle --release
```
Output: `build/app/outputs/bundle/release/app-release.aab`

### iOS (Mac only)
```bash
flutter build ios --release
```

### Web
```bash
flutter build web --release
```
Output: `build/web/`

## 🧪 Quick Test

Setelah app berjalan:

1. ✅ **See book list** - Home page dengan 10 buku
2. ✅ **Search** - Ketik "Atomic" di search bar
3. ✅ **Filter** - Tap chip "Fiction"
4. ✅ **Favorite** - Tap icon ❤️ pada buku
5. ✅ **Detail** - Tap salah satu buku
6. ✅ **Navigate** - Tap back button

Jika semua berfungsi → **SUCCESS!** ✅

## 🐛 Troubleshooting

### Error: Flutter not found
```bash
# Verify Flutter in PATH
which flutter

# If not found, add to PATH:
export PATH="$PATH:/path/to/flutter/bin"

# Add to ~/.bashrc or ~/.zshrc for permanent
echo 'export PATH="$PATH:/path/to/flutter/bin"' >> ~/.bashrc
source ~/.bashrc
```

### Error: No devices available
```bash
# For Android:
# 1. Open Android Studio
# 2. Start AVD Manager
# 3. Launch emulator

# For Web:
flutter run -d chrome

# For physical device:
# 1. Enable Developer Options
# 2. Enable USB Debugging
# 3. Connect via USB
# 4. Accept on phone
```

### Error: Dependencies not found
```bash
flutter clean
flutter pub get
```

### Error: Build fails
```bash
# Clean build
flutter clean

# Get dependencies fresh
rm pubspec.lock
flutter pub get

# Try again
flutter run
```

### Error: Version incompatibility
```bash
# Check Flutter version
flutter --version

# Upgrade Flutter
flutter upgrade

# Get latest dependencies
flutter pub upgrade
```

## 📱 Platform-Specific Setup

### Android Specific
```bash
# Check Android setup
flutter doctor --android-licenses

# Accept all licenses
# Then run app
```

### iOS Specific (Mac only)
```bash
# Install CocoaPods
sudo gem install cocoapods

# Setup iOS
cd ios
pod install
cd ..

# Run
flutter run
```

### Web Specific
```bash
# Enable web support (if not enabled)
flutter config --enable-web

# Run on web
flutter run -d chrome
```

## 🎨 Development Tips

### Hot Reload
Save file → Auto reload (jika enabled di editor)

Atau tekan `r` di terminal.

### Widget Inspector
```bash
# Run with DevTools
flutter run --observatory-port=8888

# Open DevTools in browser
# Inspect widget tree
```

### Performance Mode
```bash
# Run in profile mode
flutter run --profile

# Check performance
```

## 📖 Next Steps

1. ✅ App running → Read `FEATURES.md` untuk detail features
2. ✅ Want to verify → Read `HOW_TO_VERIFY.md`
3. ✅ Check submission → Read `SUBMISSION_CHECKLIST.md`
4. ✅ Understand code → Read code comments + `PROJECT_SUMMARY.md`

## 🎯 Common Commands Reference

```bash
# Development
flutter run                    # Run app
flutter run -d chrome         # Run on web
flutter hot reload            # Reload code
flutter hot restart           # Restart app

# Building
flutter build apk             # Android APK
flutter build appbundle       # Android AAB
flutter build ios             # iOS build
flutter build web             # Web build

# Maintenance
flutter clean                 # Clean build files
flutter pub get               # Get dependencies
flutter pub upgrade           # Upgrade dependencies
flutter analyze               # Analyze code
flutter format lib/           # Format code

# Info
flutter doctor               # Check setup
flutter devices              # List devices
flutter --version            # Flutter version
```

## 💡 Pro Tips

1. **Use VS Code/Android Studio** - Better development experience
2. **Enable Hot Reload** - Faster development
3. **Use DevTools** - Debugging dan performance
4. **Check flutter doctor** - Verify setup sebelum development
5. **Read error messages** - Flutter errors biasanya descriptive

## ✅ Success Criteria

App berhasil jika:
- ✅ Compile tanpa error
- ✅ Bisa dibuka dan jalan
- ✅ Tidak crash
- ✅ Semua fitur berfungsi
- ✅ UI tampil dengan benar
- ✅ Navigasi smooth

## 📞 Need Help?

1. Check `HOW_TO_VERIFY.md` - Detailed verification
2. Check `README.md` - Full documentation  
3. Check code comments - Inline documentation
4. Run `flutter doctor` - System diagnostics

---

**Happy Coding! 🚀**

*Last Updated: October 30, 2025*

