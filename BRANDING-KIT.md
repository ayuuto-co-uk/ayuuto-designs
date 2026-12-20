# `BRANDING-KIT`

## Brand System & Multi-Platform Asset Repository

Official brand identity, vector source-of-truth files, compiled raster assets, and cross-platform UI theme tokens for **Ayuuto** (`ayuuto.co.uk`) — a community-based Rotating Savings and Credit Association (ROSCA / *Hagbad*) platform.

---

## 1. Brand Overview & Design Philosophy

**Ayuuto** (derived from the Italian *aiuto*, meaning "help", and also known as *Hagbad* in Somali) enables trusted circles of friends, family, and community members to pool regular contributions and rotate interest-free lump-sum payouts.

### Visual Identity

- **Somali National Flag Palette:** Anchored strictly in official Somali Sky Blue (`#418FDE`) and Pure White (`#FFFFFF`).
- **The Ayuuto Emblem:** Centers the five-pointed white **Star of Unity** (*Xiddigta Midnimada*) surrounded by **five rotating cycle arcs and five community member nodes** arranged in exact $72^\circ$ rotational symmetry—symbolizing collective contributions and rotating payouts until every member receives their turn.
- **Universal Light & Dark Mode Compatibility:**
  - All standalone icons and badges feature an adaptive framing keyline so Somali Sky Blue (`#418FDE`) never bleeds into dark surfaces and `#FFFFFF` elements remain crisp on pure white backgrounds.
  - Master SVGs include embedded `@media (prefers-color-scheme: dark)` rules for automatic theme adaptation, paired with explicit `-light` and `-dark` locked variants for native mobile asset catalogs and raster pipelines.
- **Typography:** Uses [**Space Grotesk**](https://fonts.google.com/specimen/Space+Grotesk) (`700 Bold` with `-0.03em` tracking for primary logotypes; `500 Medium` and `400 Regular` for subtitles and UI).

---

## 2. Repository Structure

```text
branding-kit/
├── README.md
├── svg/                                 # Single Source of Truth (16 Vector Masters)
│   ├── ayuuto-icon-universal.svg        # Squircle app icon w/ Light/Dark keyline
│   ├── ayuuto-icon-fullbleed.svg        # Full-bleed square master for OS masking (iOS/Play)
│   ├── ayuuto-mark-symbol.svg           # Android Adaptive safe-zone standalone emblem
│   ├── ayuuto-mark-monochrome-white.svg # Android 13+ themed icon & dark status bar mark
│   ├── ayuuto-mark-monochrome-blue.svg  # Light status bar & single-ink print mark
│   ├── ayuuto-logo-horizontal.svg       # Auto-adaptive horizontal lockup (1200x320)
│   ├── ayuuto-logo-horizontal-light.svg # Explicit Light Mode horizontal lockup
│   ├── ayuuto-logo-horizontal-dark.svg  # Explicit Dark Mode horizontal lockup
│   ├── ayuuto-logo-stacked.svg          # Auto-adaptive vertical/splash lockup (800x800)
│   ├── ayuuto-logo-stacked-light.svg    # Explicit Light Mode stacked lockup
│   ├── ayuuto-logo-stacked-dark.svg     # Explicit Dark Mode stacked lockup
│   ├── ayuuto-wordmark.svg              # Auto-adaptive logotype wordmark (640x180)
│   ├── ayuuto-wordmark-light.svg        # Explicit Light Mode wordmark
│   ├── ayuuto-wordmark-dark.svg         # Explicit Dark Mode wordmark
│   ├── ayuuto-favicon.svg               # Optically simplified micro-mark for 16px-64px
│   └── ayuuto-og-banner.svg             # OpenGraph / Social feature graphic (1200x630)
├── ico/
│   └── favicon.ico                      # Multi-resolution .ico (16x16, 32x32, 48x48, 64x64)
├── png/                                 # 29 Transparent & App-Store-Compliant PNG Exports
├── jpeg/                                # 35 Flattened JPEGs (Light #FFFFFF & Dark #0B1622)
├── themes/                              # Cross-Platform Light & Dark UI Theme Definitions
│   ├── web/
│   │   ├── ayuuto-theme.css             # CSS Custom Properties + Space Grotesk import
│   │   └── site.webmanifest             # PWA manifest configured with Ayuuto icons & colors
│   ├── android/
│   │   ├── Theme.kt                     # Jetpack Compose Material 3 Light/Dark ColorScheme
│   │   ├── values/colors.xml            # Android XML Light palette
│   │   └── values-night/colors.xml      # Android XML Dark palette
│   ├── ios/
│   │   └── AyuutoTheme.swift            # SwiftUI + dynamic UIColor Light/Dark tokens
│   └── tokens/
│       └── ayuuto-design-tokens.json    # Platform-agnostic W3C/Style-Dictionary JSON tokens
└── scripts/
    └── build_branding.py                # Deterministic SVG -> PNG, JPEG, and .ico compiler
```

---

## 3. Logo Form Factors & Platform Matrix

| Form Factor | Source SVG | Compiled Outputs (`png/`, `jpeg/`, `ico/`) | Target Use Cases |
| :--- | :--- | :--- | :--- |
| **Universal App Icon** | `ayuuto-icon-universal.svg` | `1024`, `512`, `192`, `144`, `96`, `72`, `48` | Web avatars, PWA icons, Android launcher & Play Store |
| **Full-Bleed iOS Icon** | `ayuuto-icon-fullbleed.svg` | `1024` (opaque RGB), `180`, `167`, `152`, `120` | Apple App Store, iPhone/iPad Home Screen, `apple-touch-icon` |
| **Standalone Symbol** | `ayuuto-mark-symbol.svg` | `512` PNG & Light/Dark JPEGs | Android Adaptive Icon foreground (`108dp` safe zone), app UI |
| **Monochrome Marks** | `ayuuto-mark-monochrome-*.svg` | `512` White & Somali Blue PNG/JPEG | Android 13+ Material You themed icons, notification status bars |
| **Horizontal Lockup** | `ayuuto-logo-horizontal*.svg` | `1200×320` Adaptive, Light, & Dark | Website navigation headers, desktop layouts, documentation |
| **Stacked Lockup** | `ayuuto-logo-stacked*.svg` | `800×800` Adaptive, Light, & Dark | iOS Launch Screens, Android SplashScreens, auth/onboarding |
| **Wordmark Only** | `ayuuto-wordmark*.svg` | `640×180` Adaptive, Light, & Dark | Compact mobile app bars, footers, partner co-branding |
| **Favicon Suite** | `ayuuto-favicon.svg` | `favicon.ico` + `16`, `32`, `48`, `64` PNGs | Browser tabs, bookmarks, Windows/desktop shortcuts |
| **Social / OG Banner** | `ayuuto-og-banner.svg` | `1200×630` PNG & JPEG | OpenGraph link previews, X/Twitter cards, store feature banners |

---

## 4. Cross-Platform Colour Palette

Pure Somali Sky Blue (`#418FDE`) on Pure White (`#FFFFFF`) has a contrast ratio of **3.38:1** (WCAG AA compliant for large typography, buttons, and iconography). To ensure **WCAG AA/AAA compliance ($\ge 4.5:1$)** for body text and clear surface hierarchy across Light and Dark modes, harmonized tonal tokens along the same $210^\circ$ hue axis are provided across Web, Android, and iOS:

| Token Role | Light Mode | Dark Mode | Purpose |
| :--- | :--- | :--- | :--- |
| `primary` (Somali Sky Blue) | `#418FDE` | `#418FDE` | Core brand surfaces, primary buttons, active states, badges |
| `onPrimary` (Pure White) | `#FFFFFF` | `#FFFFFF` | Emblem foreground, text/icons placed over Somali Sky Blue |
| `primaryText` (Accessible Link) | `#1B5EA8` | `#73B3F2` | Body links & small interactive labels (`6.54:1` Light / `8.21:1` Dark) |
| `primaryContainer` | `#EBF4FD` | `#133458` | Highlighted pot cards, active member payout turn indicators |
| `onPrimaryContainer` | `#0B2545` | `#D6E9FC` | Text inside highlighted primary containers |
| `background` | `#FFFFFF` | `#0B1622` | Root page / screen canvas |
| `surface` | `#F5F9FE` | `#122234` | Cards, contribution rows, bottom sheets |
| `surfaceElevated` | `#E8F1FC` | `#1A2F46` | Modals, dialogs, floating navigation bars |
| `textPrimary` | `#0B1F3A` | `#FFFFFF` | Headings, pot amounts, member names |
| `textSecondary` | `#4A6382` | `#A7C0DC` | Cycle dates, metadata, captions |
| `border` | `#D4E4F7` | `#243B55` | Hairline dividers, card borders, form inputs |
| `success` | `#15803D` | `#4ADE80` | Confirmed contribution / payout completed |
| `warning` | `#B45309` | `#FBBF24` | Upcoming payment reminder |
| `error` | `#DC2626` | `#F87171` | Overdue / missed contribution alert |

---

## 5. Rebuilding Assets from SVG Sources

All `.svg` files in `svg/` are the **single source of truth**. Whenever a vector master is updated, regenerate every PNG, JPEG, and multi-size `.ico` asset deterministically using the included build script.

### Prerequisites

1. Install [**Space Grotesk**](https://fonts.google.com/specimen/Space+Grotesk) (`Regular`, `Medium`, `Bold`) into your system fonts so the SVG rasterizer embeds the exact Space Grotesk glyph curves into wordmark PNGs and JPEGs.
2. Install Python 3.9+ and the required imaging libraries:

```bash
pip install cairosvg pillow
```

### Run the Build

```bash
python3 scripts/build_branding.py
```

This recompiles:

- Explicit `-light.svg` and `-dark.svg` lockup variants in `svg/`
- All iOS, Android, and Web/PWA transparent PNGs in `png/`
- All Light (`#FFFFFF`) and Dark (`#0B1622`) composited JPEGs in `jpeg/`
- Multi-resolution `ico/favicon.ico` (`16×16`, `32×32`, `48×48`, `64×64`)

---

## 6. Quick Integration Snippets

### Web (`<head>`)

```html
<link rel="icon" href="/ico/favicon.ico" sizes="48x48">
<link rel="icon" href="/svg/ayuuto-favicon.svg" type="image/svg+xml">
<link rel="apple-touch-icon" href="/png/ayuuto-web-apple-touch-180.png">
<link rel="manifest" href="/themes/web/site.webmanifest">
<link rel="stylesheet" href="/themes/web/ayuuto-theme.css">
<meta property="og:image" content="https://ayuuto.co.uk/png/ayuuto-og-banner.png">
```

### Android (Jetpack Compose)

Copy `themes/android/Theme.kt`, `values/colors.xml`, and `values-night/colors.xml` into your module, add the `Space Grotesk` `.ttf` files under `res/font/`, and wrap your root composable in `AyuutoTheme { ... }`.

### iOS (SwiftUI)

Add `themes/ios/AyuutoTheme.swift` to your Xcode target, register `SpaceGrotesk-Regular.ttf`, `SpaceGrotesk-Medium.ttf`, and `SpaceGrotesk-Bold.ttf` under `UIAppFonts` in `Info.plist`, and reference `AyuutoTheme.somaliBlue`, `AyuutoTheme.background`, and `AyuutoTheme.heading()`.