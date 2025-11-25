# 🐕 Foxterrier Verband - Modern Website Redesign

A modern, responsive, and visually striking Flutter Web redesign of the [Deutscher Foxterrier-Verband e.V.](https://foxterrier-verband.de/) website.

## ✨ Features

### 🎨 Design
- **Modern & Elegant**: Clean, contemporary layout with smooth transitions and subtle animations
- **Responsive Design**: Optimized for desktop, tablet, and mobile devices
- **Color Palette**: Authentic green (#4A7C2C), dark green (#2D5016), white, and gold (#D4AF37) from the original site
- **Google Fonts**: Uses Poppins for a modern, professional appearance
- **Smooth Animations**: AnimatedContainer, fade transitions, and hover effects

### 📱 Pages
1. **Home Page**
   - Stunning SliverAppBar with hero image
   - Welcome section with organization badges (FCI, VDH, JGHV)
   - Information cards showcasing services
   - Quick links to key resources
   - Responsive navigation

2. **About Page**
   - Association history and mission
   - Membership information
   - Contact section
   - Detailed information about the organization

3. **Breeds Page**
   - Beautiful cards for both Fox Terrier varieties:
     - Glatthaar-Foxterrier (Smooth Fox Terrier)
     - Drahthaar-Foxterrier (Wire Fox Terrier)
   - Detailed breed characteristics
   - Common traits section

### 🛠️ Technical Features
- **Flutter 3.5+**: Latest stable version
- **Material Design 3**: Modern Material You theming
- **No Deprecated Methods**: Clean, future-proof code
- **Modular Architecture**: Reusable widgets and clean code structure
- **Production-Ready**: Optimized for performance and maintainability

## 🚀 Getting Started

### Prerequisites
- Flutter SDK 3.5.0 or higher
- Dart 3.5.0 or higher
- Web browser (Chrome, Firefox, Safari, or Edge)

### Installation

1. **Clone or download this project**
   ```bash
   cd foxterrier_web
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the application**
   ```bash
   flutter run -d chrome
   ```
   
   Or for a production build:
   ```bash
   flutter build web --release
   ```

### Building for Production

To create an optimized production build:

```bash
flutter build web --release --web-renderer canvaskit
```

The build output will be in `build/web/` directory. You can deploy this to any static hosting service like:
- Firebase Hosting
- Netlify
- Vercel
- GitHub Pages
- AWS S3 + CloudFront

## 📂 Project Structure

```
foxterrier_web/
├── lib/
│   ├── main.dart                      # App entry point with theme configuration
│   ├── screens/
│   │   ├── home_screen.dart          # Home page with hero section
│   │   ├── about_screen.dart         # About the association
│   │   └── breeds_screen.dart        # Fox Terrier breeds showcase
│   └── widgets/
│       └── responsive_nav_bar.dart   # Reusable navigation bar
├── web/
│   ├── index.html                     # Main HTML file
│   └── manifest.json                  # PWA manifest
├── pubspec.yaml                       # Dependencies
└── README.md                          # This file
```

## 🎨 Color Scheme

| Color | Hex Code | Usage |
|-------|----------|-------|
| Dark Green | `#2D5016` | Primary color, headers, navigation |
| Green | `#4A7C2C` | Secondary color, accents |
| Gold | `#D4AF37` | Tertiary color, highlights, CTAs |
| White | `#FFFFFF` | Background, text on dark backgrounds |

## 🔧 Customization

### Changing Colors

Edit the theme configuration in `lib/main.dart`:

```dart
colorScheme: ColorScheme.fromSeed(
  seedColor: const Color(0xFF2D5016), // Your primary color
  primary: const Color(0xFF2D5016),
  secondary: const Color(0xFF4A7C2C),
  tertiary: const Color(0xFFD4AF37),
),
```

### Changing Fonts

Update the Google Fonts in `lib/main.dart`:

```dart
textTheme: GoogleFonts.montserratTextTheme(), // Change to your preferred font
```

### Adding New Pages

1. Create a new file in `lib/screens/`
2. Add the route in `lib/main.dart`:
   ```dart
   routes: {
     '/your-route': (context) => const YourScreen(),
   }
   ```
3. Add navigation link in `lib/widgets/responsive_nav_bar.dart`

## 📱 Responsive Breakpoints

- **Mobile**: < 800px width
- **Desktop**: ≥ 800px width

The app automatically adjusts layout, font sizes, and spacing based on screen width.

## 🌐 Browser Support

- ✅ Chrome (recommended)
- ✅ Firefox
- ✅ Safari
- ✅ Edge
- ✅ Mobile browsers (iOS Safari, Chrome Mobile)

## 📦 Dependencies

- `google_fonts`: ^6.2.1 - Custom web fonts
- `flutter_svg`: ^2.0.10+1 - SVG rendering
- `url_launcher`: ^6.3.0 - External link handling
- `smooth_page_indicator`: ^1.2.0+3 - Page indicators

## 🎯 Key Improvements Over Original Site

1. **Modern Design Language**: Contemporary UI with Material Design 3
2. **Better Navigation**: Intuitive, responsive navigation bar
3. **Enhanced Mobile Experience**: Touch-optimized interface
4. **Performance**: Fast loading with optimized assets
5. **Accessibility**: Semantic HTML and proper contrast ratios
6. **SEO Ready**: Proper meta tags and semantic structure
7. **Progressive Web App**: Can be installed on devices

## 🐛 Known Issues & Future Enhancements

### Future Enhancements
- [ ] Multi-language support (German/English)
- [ ] Search functionality
- [ ] Event calendar integration
- [ ] Member portal
- [ ] Photo gallery
- [ ] News/blog section
- [ ] Contact form with email integration
- [ ] Interactive breeder map
- [ ] Dog registration system

## 📄 License

This is a redesign concept. The original content belongs to Deutscher Foxterrier-Verband e.V.

## 🤝 Contributing

This is a demonstration project. For the official website, please contact the Deutscher Foxterrier-Verband e.V. directly.

## 📞 Contact

For questions about the Deutscher Foxterrier-Verband e.V., visit:
- Website: https://foxterrier-verband.de/
- Official contact information available on their website

## 🙏 Acknowledgments

- Original website: Deutscher Foxterrier-Verband e.V.
- Design inspiration: Modern web design trends
- Images: Unsplash (placeholder images for demonstration)
- Icons: Material Design Icons

---

**Note**: This is a modern redesign concept created with Flutter Web. It demonstrates how the original website could be enhanced with contemporary design patterns, improved responsiveness, and better user experience while maintaining the organization's branding and color scheme.
