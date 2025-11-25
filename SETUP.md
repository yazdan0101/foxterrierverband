# 🚀 Quick Setup Guide

## Prerequisites Check

Before starting, ensure you have:

1. **Flutter SDK** (version 3.5.0 or higher)
   ```bash
   flutter --version
   ```
   
   If not installed, visit: https://flutter.dev/docs/get-started/install

2. **Enable Flutter Web** (if not already enabled)
   ```bash
   flutter config --enable-web
   ```

## Step-by-Step Setup

### 1. Install Dependencies

```bash
cd foxterrier_web
flutter pub get
```

### 2. Verify Installation

```bash
flutter doctor
```

Make sure there are no critical errors (warnings about Android Studio or Xcode are OK for web-only development).

### 3. Run the Application

#### Development Mode (Hot Reload)
```bash
flutter run -d chrome
```

#### Different Browser Options
```bash
# For Edge
flutter run -d edge

# For Firefox
flutter run -d firefox

# To see all available devices
flutter devices
```

### 4. Build for Production

```bash
# Build optimized web version
flutter build web --release

# Build with CanvasKit renderer (better performance)
flutter build web --release --web-renderer canvaskit

# Build with HTML renderer (better compatibility)
flutter build web --release --web-renderer html
```

The production build will be in `build/web/` directory.

## 🔧 Troubleshooting

### Issue: "flutter: command not found"
**Solution**: Flutter is not in your PATH. Add Flutter to your system PATH:

**macOS/Linux:**
```bash
export PATH="$PATH:`pwd`/flutter/bin"
```

**Windows:**
Add `C:\path\to\flutter\bin` to your System Environment Variables.

### Issue: Dependencies not resolving
**Solution**: Clear cache and reinstall:
```bash
flutter clean
flutter pub get
```

### Issue: Web not enabled
**Solution**: Enable web support:
```bash
flutter config --enable-web
flutter create .
```

### Issue: Google Fonts not loading
**Solution**: This is normal in development. Fonts load from Google CDN and may be cached. Clear browser cache or wait a moment.

## 📱 Testing on Mobile Devices

### Option 1: Using Chrome DevTools
1. Run the app: `flutter run -d chrome`
2. Open Chrome DevTools (F12)
3. Click the device toolbar icon (Toggle device toolbar)
4. Select a mobile device from the dropdown

### Option 2: Local Network Testing
1. Build the web app: `flutter build web --release`
2. Serve the build folder:
   ```bash
   # Using Python
   cd build/web
   python3 -m http.server 8000
   ```
3. Access from mobile device: `http://YOUR_IP:8000`

## 🌐 Deployment Options

### Firebase Hosting (Recommended)
```bash
# Install Firebase CLI
npm install -g firebase-tools

# Login and initialize
firebase login
firebase init hosting

# Deploy
flutter build web --release
firebase deploy
```

### Netlify
1. Build: `flutter build web --release`
2. Drag and drop `build/web` folder to Netlify
3. Or connect GitHub repo for automatic deployments

### GitHub Pages
1. Build: `flutter build web --release --base-href "/repository-name/"`
2. Copy `build/web` contents to `gh-pages` branch
3. Enable GitHub Pages in repository settings

### Vercel
```bash
# Install Vercel CLI
npm install -g vercel

# Deploy
flutter build web --release
cd build/web
vercel
```

## ✅ Verification Checklist

After setup, verify:

- [ ] Home page loads correctly
- [ ] Navigation works between pages
- [ ] Images display properly
- [ ] Fonts load (Poppins from Google Fonts)
- [ ] Responsive design works (resize browser window)
- [ ] Mobile menu appears on small screens
- [ ] Colors match the theme (green, dark green, white, gold)
- [ ] Animations are smooth
- [ ] No console errors

## 🎨 Customization Quick Start

### Change Primary Color
File: `lib/main.dart`
```dart
primary: const Color(0xFF2D5016), // Change this hex code
```

### Change Font
File: `lib/main.dart`
```dart
textTheme: GoogleFonts.montserratTextTheme(), // Change font name
```

### Add New Page
1. Create: `lib/screens/new_screen.dart`
2. Register route in `lib/main.dart`:
   ```dart
   '/new': (context) => const NewScreen(),
   ```
3. Add to navigation: `lib/widgets/responsive_nav_bar.dart`

## 📊 Performance Tips

1. **Optimize Images**: Use WebP format and appropriate sizes
2. **Enable Web Renderer**: Use CanvasKit for better performance
3. **Lazy Loading**: Load images only when needed
4. **Minification**: Always use `--release` flag for production
5. **Caching**: Configure proper cache headers on your hosting

## 🆘 Need Help?

- Flutter Documentation: https://flutter.dev/docs
- Flutter Web: https://flutter.dev/web
- Stack Overflow: https://stackoverflow.com/questions/tagged/flutter
- Flutter Discord: https://discord.gg/flutter

## 📝 Next Steps

After successful setup:

1. ✅ Explore all three pages
2. ✅ Test responsive behavior
3. ✅ Customize colors and content
4. ✅ Add your own images
5. ✅ Build and deploy

Happy coding! 🎉
