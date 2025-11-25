# 🎨 Visual Design Guide

## Color Palette

### Primary Colors
```
█████ Dark Green #2D5016    Primary brand color, headers, navigation
█████ Green #4A7C2C         Secondary color, accents, buttons
█████ Gold #D4AF37          Tertiary color, highlights, CTAs
█████ White #FFFFFF         Background, text on dark
```

### Usage Examples
```
╔══════════════════════════════════════════════════╗
║  🟢 Dark Green (#2D5016)                        ║
╠══════════════════════════════════════════════════╣
║  • Navigation bar background                     ║
║  • Page headers                                  ║
║  • Primary buttons                               ║
║  • Footer background                             ║
║  • Main headings text                            ║
╚══════════════════════════════════════════════════╝

╔══════════════════════════════════════════════════╗
║  🟢 Green (#4A7C2C)                             ║
╠══════════════════════════════════════════════════╣
║  • Secondary buttons                             ║
║  • Hover states                                  ║
║  • Accent elements                               ║
║  • Gradient combinations                         ║
╚══════════════════════════════════════════════════╝

╔══════════════════════════════════════════════════╗
║  🟡 Gold (#D4AF37)                              ║
╠══════════════════════════════════════════════════╣
║  • Call-to-action buttons                        ║
║  • Active navigation indicators                  ║
║  • Badges and highlights                         ║
║  • Important text accents                        ║
╚══════════════════════════════════════════════════╝
```

## Typography

### Font: Poppins (Google Fonts)

```
Hero Heading (48-56px, Bold)
═══════════════════════════════════════
Used for: Page titles in hero sections

Heading 1 (36-40px, Bold)
────────────────────────────────
Used for: Main section headings

Heading 2 (28-32px, Bold)
─────────────────────────
Used for: Subsection titles

Heading 3 (20-24px, SemiBold)
──────────────────────
Used for: Card titles

Body Large (18px, Regular)
──────────────────
Used for: Introductory text

Body (16px, Regular)
────────────
Used for: Main content

Body Small (14px, Regular)
─────────────
Used for: Secondary content

Caption (12px, Medium)
──────────
Used for: Metadata, badges
```

## Layout Structure

### Desktop Layout (≥800px)
```
╔════════════════════════════════════════════════════════════╗
║  🟢 NAVIGATION BAR (Dark Green)                           ║
║  Logo  |  Home  |  Über den Verband  |  Rassen  [Kontakt]║
╠════════════════════════════════════════════════════════════╣
║                                                            ║
║                    🖼️ HERO IMAGE                          ║
║              (600px height, full width)                    ║
║                                                            ║
║         Deutscher Foxterrier-Verband e.V.                 ║
║         ════════════════════════════                      ║
║         Subtitle text here                                ║
║         [Button]  [Button]                                ║
║                                                            ║
╠════════════════════════════════════════════════════════════╣
║                    CONTENT SECTION                         ║
║  ┌──────────┐  ┌──────────┐  ┌──────────┐               ║
║  │  Card 1  │  │  Card 2  │  │  Card 3  │               ║
║  │  Icon    │  │  Icon    │  │  Icon    │               ║
║  │  Title   │  │  Title   │  │  Title   │               ║
║  │  Text    │  │  Text    │  │  Text    │               ║
║  └──────────┘  └──────────┘  └──────────┘               ║
╠════════════════════════════════════════════════════════════╣
║  🟢 FOOTER (Dark Green)                                   ║
║  © 2025 Deutscher Foxterrier-Verband e.V.                ║
╚════════════════════════════════════════════════════════════╝
```

### Mobile Layout (<800px)
```
╔═══════════════════════════════╗
║  🟢 NAV  [Logo]  [☰ Menu]   ║
╠═══════════════════════════════╣
║                               ║
║      🖼️ HERO IMAGE           ║
║     (400px height)            ║
║                               ║
║  Deutscher Foxterrier-        ║
║  Verband e.V.                 ║
║  ═══════                      ║
║  Subtitle text                ║
║  [Button]                     ║
║  [Button]                     ║
║                               ║
╠═══════════════════════════════╣
║    CONTENT (Stacked)          ║
║  ┌─────────────────────┐     ║
║  │  Card 1             │     ║
║  │  Icon               │     ║
║  │  Title              │     ║
║  │  Text               │     ║
║  └─────────────────────┘     ║
║  ┌─────────────────────┐     ║
║  │  Card 2             │     ║
║  └─────────────────────┘     ║
║  ┌─────────────────────┐     ║
║  │  Card 3             │     ║
║  └─────────────────────┘     ║
╠═══════════════════════════════╣
║  🟢 FOOTER                   ║
║  © 2025 DFV                  ║
╚═══════════════════════════════╝
```

## Component Examples

### Navigation Bar
```
Desktop:
╔════════════════════════════════════════════════════════════╗
║ 🟢 [🐾 Logo] DFV  |  Home  Über  Rassen       [🟡 Kontakt]║
╚════════════════════════════════════════════════════════════╝
     Dark Green         White text             Gold button

Mobile:
╔═══════════════════════════════╗
║ 🟢 [🐾 Logo]        [☰ Menu] ║
╚═══════════════════════════════╝
```

### Card Component
```
╔═══════════════════════════════════╗
║  ┌─────────────────────────┐     ║
║  │   🖼️ Image (300px)      │     ║
║  └─────────────────────────┘     ║
║  ┌─────────────────────────┐     ║
║  │ 🟢 Badge / Title        │     ║
║  └─────────────────────────┘     ║
║                                   ║
║  Description text goes here       ║
║  with multiple lines of           ║
║  content explaining details       ║
║                                   ║
║  ✓ Feature 1                      ║
║  ✓ Feature 2                      ║
║  ✓ Feature 3                      ║
║                                   ║
║  [🟡 Button / Call-to-Action]    ║
╚═══════════════════════════════════╝
  White background, rounded corners
  Shadow elevation: 4-8px
  Border radius: 16px
```

### Button Styles
```
Primary Button (Gold):
┌─────────────────────┐
│  🟡 Primary Action │  ← Gold background
└─────────────────────┘   Dark green text
  Hover: Slightly darker gold

Secondary Button (Outlined):
┌─────────────────────┐
│  🟢 Secondary      │  ← Green border
└─────────────────────┘   Green text
  Hover: Filled green background
```

### Icon Circles
```
  ┌─────┐
  │ 🟢  │  64x64px circle
  │ 🐾  │  Primary green background
  └─────┘  White icon
  
  Used for: Feature icons, section headers
```

## Page Layouts

### Home Page Flow
```
1. Hero Section (600px)
   ├─ Background image with gradient overlay
   ├─ Large heading
   ├─ Subtitle
   └─ Two CTA buttons

2. Welcome Section (white background)
   ├─ Centered heading
   ├─ Intro paragraph
   └─ Three membership badges

3. Info Cards Section (light gray background)
   ├─ Section heading
   └─ Three cards in a row (desktop) / stacked (mobile)

4. Quick Links Section (white background)
   └─ Four prominent buttons

5. Footer (dark green)
   └─ Copyright and affiliations
```

### Breeds Page Layout
```
1. Hero Section
   └─ "Foxterrier-Rassen" title

2. Introduction
   └─ Centered explanation text

3. Breed Cards (side-by-side on desktop)
   ├─ Glatthaar-Foxterrier card
   │  ├─ Large breed photo
   │  ├─ Description
   │  ├─ Feature checklist
   │  └─ "Mehr erfahren" button
   │
   └─ Drahthaar-Foxterrier card
      ├─ Large breed photo
      ├─ Description
      ├─ Feature checklist
      └─ "Mehr erfahren" button

4. Characteristics Grid
   └─ Six trait cards (3x2 on desktop, stacked on mobile)

5. Footer
```

## Spacing System

```
Micro (4px)    ─┐
Small (8px)    ─┼─ Within components
Medium (12px)  ─┘

Default (16px) ─┐
Large (24px)   ─┼─ Between components
XLarge (32px)  ─┘

2XL (48px)     ─┐
Huge (80px)    ─┴─ Section spacing
```

## Animation Examples

### Hover Effects
```
Navigation Links:
  Normal:  Text
           ──── (no underline)
  
  Hover:   Text
           ════ (gold underline appears)

Cards:
  Normal:  elevation: 4
           transform: scale(1.0)
  
  Hover:   elevation: 8
           transform: scale(1.02)
           (slight lift and grow)
```

### Page Transitions
```
Route Change:
  [Page A] ─────▶ fade out (200ms)
           ─────▶ fade in (200ms)
           [Page B]
```

## Responsive Breakdowns

### Navigation
```
≥800px (Desktop):        <800px (Mobile):
┌─────────────────┐      ┌──────────────┐
│ Logo  Menu  CTA │      │ Logo  [☰]   │
└─────────────────┘      └──────────────┘
     Always visible         Hamburger menu
```

### Cards
```
≥800px (Desktop):        <800px (Mobile):
┌───┬───┬───┐           ┌──────────┐
│ 1 │ 2 │ 3 │           │    1     │
└───┴───┴───┘           ├──────────┤
   3 columns            │    2     │
                        ├──────────┤
                        │    3     │
                        └──────────┘
                          Stacked
```

## Best Practices Applied

✅ Generous white space
✅ Clear visual hierarchy  
✅ Consistent spacing (8px grid)
✅ Accessible color contrast (WCAG AA)
✅ Touch-friendly targets (48x48px minimum)
✅ Fast load times
✅ Smooth animations (60fps)
✅ Intuitive navigation
✅ Mobile-first approach
✅ Progressive enhancement

---

This visual guide represents the complete design system used throughout the Flutter Web application.
