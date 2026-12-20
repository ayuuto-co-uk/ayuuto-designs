# Ayuuto Brand & Multi-Platform Design Kit

Complete branding and theme assets for **Ayuuto** (*Hagbad* / community rotating savings and credit association), anchored on the official colours of the **Flag of Somalia**:

- **Somali Sky Blue:** `#418FDE`
- **Pure White:** `#FFFFFF`
- **Brand Typeface:** [Space Grotesk](https://fonts.google.com/specimen/Space+Grotesk) (`400 Regular`, `500 Medium`, `700 Bold`)

## Directory Structure

- `svg/` — **Single Source of Truth** vector masters (16 files):
  - `ayuuto-icon-universal.svg` — Rounded squircle badge with inner white keyline for universal Light & Dark visibility.
  - `ayuuto-icon-fullbleed.svg` — Full-bleed opaque square master for iOS App Store & OS-masked launchers.
  - `ayuuto-mark-symbol.svg` — Circular standalone emblem (Android Adaptive Icon safe-zone compliant).
  - `ayuuto-mark-monochrome-white.svg` & `ayuuto-mark-monochrome-blue.svg` — Single-colour marks for Android 13+ themed icons, status bars, and embossing.
  - `ayuuto-logo-horizontal.svg` (+ `-light.svg`, `-dark.svg`) — Primary website & header lockup (`1200x320`).
  - `ayuuto-logo-stacked.svg` (+ `-light.svg`, `-dark.svg`) — Vertical splash & onboarding lockup (`800x800`).
  - `ayuuto-wordmark.svg` (+ `-light.svg`, `-dark.svg`) — Compact logotype (`640x180`).
  - `ayuuto-favicon.svg` — Optical-size simplified mark for `16px–64px` tabs.
  - `ayuuto-og-banner.svg` — `1200x630` OpenGraph / social share banner.
- `png/` — 29 rasterized PNG exports across iOS (`1024`, `180`, `167`, `152`, `120`), Android (`512`, `xxxhdpi` `192` through `mdpi` `48`), Web PWA (`512`, `192`), favicons (`64`, `48`, `32`, `16`), and Light/Dark lockups.
- `jpeg/` — 35 high-resolution JPEG exports composited cleanly onto Light (`#FFFFFF`), Dark (`#0B1622`), and Somali Blue (`#418FDE`) surfaces.
- `ico/favicon.ico` — Multi-resolution `.ico` containing `16x16`, `32x32`, `48x48`, and `64x64` layers.
- `themes/`
  - `web/ayuuto-theme.css` & `web/site.webmanifest`
  - `android/Theme.kt`, `android/values/colors.xml`, `android/values-night/colors.xml`
  - `ios/AyuutoTheme.swift`
  - `tokens/ayuuto-design-tokens.json`
- `scripts/build_branding.py` — Local rebuild script using `cairosvg` + `Pillow`. Note: Install **Space Grotesk** locally before running `build_branding.py` if you modify wordmark text so exact Space Grotesk glyph outlines are rasterized into PNG/JPEG exports.
