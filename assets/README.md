# Assets Directory

This directory contains images and logos for the Foxterrier Verband website.

## Structure

```
assets/
├── images/          # Photos of Fox Terriers, hero images, etc.
└── logos/           # DFV logo, partner organization logos
```

## Current Status

The project currently uses placeholder images from Unsplash via CDN links for demonstration purposes.

## To Add Your Own Images

1. Place your images in the appropriate subdirectory:
   - Dog photos → `assets/images/`
   - Logos → `assets/logos/`

2. Update the image references in the code:
   
   **Example in `home_screen.dart`:**
   ```dart
   // Replace CDN URL
   Image.network('https://images.unsplash.com/...')
   
   // With local asset
   Image.asset('assets/images/your-image.jpg')
   ```

3. Make sure images are referenced in `pubspec.yaml`:
   ```yaml
   flutter:
     assets:
       - assets/images/
       - assets/logos/
   ```

## Recommended Image Specifications

### Hero Images (Header backgrounds)
- Format: JPEG or WebP
- Dimensions: 1920x1080px (16:9 aspect ratio)
- File size: < 500KB (optimized for web)

### Breed Photos
- Format: JPEG or WebP
- Dimensions: 800x1200px (2:3 aspect ratio)
- File size: < 300KB

### Logos
- Format: PNG or SVG
- Dimensions: 500x500px (square) or appropriate aspect ratio
- Transparent background recommended
- File size: < 100KB

### Card Images
- Format: JPEG or WebP
- Dimensions: 600x400px (3:2 aspect ratio)
- File size: < 200KB

## Image Optimization Tools

- [TinyPNG](https://tinypng.com/) - PNG/JPEG compression
- [Squoosh](https://squoosh.app/) - Advanced image optimization
- [SVGOMG](https://jakearchibald.github.io/svgomg/) - SVG optimization

## Current Placeholder Images

The project uses these Unsplash images as placeholders:

1. **Hero Image (Home)**: Fox terrier in nature
   - URL: `https://images.unsplash.com/photo-1587300003388-59208cc962cb`

2. **Smooth Fox Terrier**: White and brown dog
   - URL: `https://images.unsplash.com/photo-1548199973-03cce0bbc87b`

3. **Wire Fox Terrier**: Wire-haired terrier
   - URL: `https://images.unsplash.com/photo-1583337130417-3346a1be7dee`

**Note**: Replace these with your actual photos for production use.

## License Considerations

- Ensure you have the rights to use all images
- Attribute photographers if required
- Consider image licenses for commercial use
- Respect copyright and usage restrictions

## Performance Tips

1. **Use appropriate formats**:
   - Photos: JPEG or WebP
   - Graphics: PNG or SVG
   - Simple icons: SVG

2. **Optimize file sizes**:
   - Compress images before adding
   - Use responsive images for different screen sizes
   - Consider lazy loading for images below the fold

3. **WebP Support**:
   - Modern browsers support WebP (smaller file sizes)
   - Provide fallbacks for older browsers if needed
