# 🛠️ Flutter Setup Guide

## Install Flutter di Linux (WSL2)

Anda mendapat error karena perlu flag `--classic`. Berikut langkah-lengkapnya:

### Option 1: Install via Snap (Recommended - Fastest)

```bash
# Install Flutter dengan classic confinement
sudo snap install flutter --classic

# Verify installation
flutter --version

# Run Flutter doctor untuk check dependencies
flutter doctor
```

### Option 2: Install via Manual Download (Alternative)

Jika snap tidak work atau ingin kontrol lebih:

```bash
# 1. Download Flutter SDK
cd ~
git clone https://github.com/flutter/flutter.git -b stable

# 2. Add to PATH
echo 'export PATH="$PATH:$HOME/flutter/bin"' >> ~/.bashrc
source ~/.bashrc

# 3. Verify
flutter --version

# 4. Run doctor
flutter doctor
```

## Post-Installation Setup

```bash
# 1. Accept Android licenses (if you have Android SDK)
flutter doctor --android-licenses

# 2. Enable web support
flutter config --enable-web

# 3. Check what's missing
flutter doctor -v
```

## Run Your Book Library App

```bash
# Navigate to project
cd /home/pratama/SelfProject/Dicoding/flutter-final

# Get dependencies
flutter pub get

# Run on Chrome (easiest for WSL2)
flutter run -d chrome

# Or run on Android emulator (if configured)
flutter run
```

## Troubleshooting

### Issue: Can't find devices

**Solution for WSL2 - Use Chrome:**
```bash
# Enable web
flutter config --enable-web

# Run on web
flutter run -d chrome
```

**Solution for Android:**
```bash
# Install Android Studio
# Setup AVD
# Connect to WSL2
# Or use physical device with USB debugging
```

### Issue: Dependencies error after flutter pub get

```bash
flutter clean
rm pubspec.lock
flutter pub get
```

### Issue: Flutter command not found after snap install

```bash
# Restart terminal or run:
export PATH="$PATH:/snap/bin"

# Then verify:
flutter --version
```

## Quick Commands Reference

```bash
# Install (choose one)
sudo snap install flutter --classic     # Via snap
# OR manual git clone (see above)

# Verify
flutter --version
flutter doctor

# Setup project
cd /home/pratama/SelfProject/Dicoding/flutter-final
flutter pub get

# Run
flutter run -d chrome                   # Web (best for WSL2)
flutter run                             # First available device
```

## Expected Output After Setup

```bash
$ flutter --version
Flutter 3.x.x • channel stable • ...
Framework • revision xxxx
Engine • revision xxxx
Tools • Dart 3.x.x • DevTools 2.x.x

$ flutter doctor
✓ Flutter (Channel stable, 3.x.x, on Linux, locale en_US.UTF-8)
✓ Chrome - develop for the web
...

$ flutter pub get
Running "flutter pub get" in flutter-final...
Resolving dependencies...
Got dependencies!
```

## For WSL2 Users (Your Case)

WSL2 doesn't have GUI by default, so **Web (Chrome) is easiest**:

```bash
# 1. Install Flutter
sudo snap install flutter --classic

# 2. Enable web
flutter config --enable-web

# 3. Get dependencies
cd /home/pratama/SelfProject/Dicoding/flutter-final
flutter pub get

# 4. Run on Chrome
flutter run -d chrome
```

Chrome will open in Windows with your Flutter app!

## Next Steps

After Flutter is installed:
1. ✅ Run `flutter doctor` to verify
2. ✅ Navigate to project directory
3. ✅ Run `flutter pub get`
4. ✅ Run `flutter run -d chrome`
5. ✅ Test the app!

Good luck! 🚀

