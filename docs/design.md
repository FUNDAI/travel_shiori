# Travel Shiori Design System

This document defines the canonical visual design language and token contract for `travel-shiori`. All CSS custom properties in `src/styles/tokens.css` must stay aligned with this specification.

## Aesthetic Principles

- **70:25:5 Edo Low-Saturation Balance**: Washi paper (`#F8F6F1`) and crisp white card surfaces form ~70% of the viewport; warm neutrals, hairlines, and muted inks form ~25%; low-saturation Edo functional colors (vermilion-clay dining, moss sightseeing, indigo-slate transit) and deep regional banners provide ~5% controlled emphasis.
- **Flat Print Hierarchy**: Standard cards stay completely flat with zero drop shadows, zero blur, and zero gradients. Structure comes from `1px` hairline borders, surface shifts, whitespace, and typographic contrast.
- **Single Source of Truth**: Components consume tokens via `src/styles/tokens.css` and never hardcode hex colors, font stacks, or trip-specific labels.

## Color Tokens

Duplicate `warning*` color groups are retired; all cautionary callouts unify under `notice-*`.

```yaml
color:
  # Base & Structure
  surface: "#F8F6F1"
  surface-card: "#FFFFFF"
  surface-completed: "#F1EDE5"
  surface-pressed: "#EFECE4"
  on-surface: "#1E1E1B"
  on-surface-card: "#1E1E1B"
  on-surface-muted: "#6E6960"
  stone-muted: "#9A948A"        # Unstamped dashed labels/borders and decorative cues only; never primary readable text
  border-hairline: "#E3DED4"
  timeline-line: "#DDD8CE"
  primary: "#1E1E1B"
  on-primary: "#F8F6F1"

  # Functional Categories
  dining: "#9E4A39"
  dining-tint: "#F6ECE9"
  on-dining: "#FFFFFF"
  on-dining-tint: "#9E4A39"

  sightseeing: "#476356"
  sightseeing-tint: "#EBF0ED"
  on-sightseeing: "#FFFFFF"
  on-sightseeing-tint: "#476356"

  transit: "#3E5569"
  transit-tint: "#EBF0F4"
  on-transit: "#FFFFFF"
  on-transit-tint: "#3E5569"

  # Notice & Scrim
  notice-bg: "#FAF4E8"
  notice-border: "#E6D8BE"
  on-notice: "#855B1E"
  scrim: "rgba(30, 30, 27, 0.36)"

  # Deep Edo Daily Regional Banners
  banner-slate: "#2E4354"
  banner-rust: "#7A3528"
  banner-moss: "#334A40"
```

### Usage Rules

- **Completed Itinerary Cards**: Render with `surface-completed` (`#F1EDE5`) background and `on-surface-muted` (`#6E6960`) text instead of lowering card opacity, preserving legibility outdoors.
- **Decorative Stone Ink**: `stone-muted` (`#9A948A`) is strictly reserved for unstamped dashed borders, empty-slot labels, and minor decorative rules. Never use it for primary readable text.
- **Daily Regional Banners**: Support a solid-color default (`banner-slate`, `banner-rust`, or `banner-moss`) and an optional `21:9` landscape photograph layered under a bottom-up translucent scrim (`rgba(30, 30, 27, 0.56)` to transparent) to keep banner typography legible.
- **Timeline Focus Indicator**: The active timeline item displays a `3px` solid left accent bar matching the current day's banner color (fallback default: `sightseeing` `#476356`).

## Typography

All sans-serif tokens declare explicit offline Traditional Chinese system fallbacks so the app stays readable without network webfonts. `Space Mono` enforces `tabular-nums` for aligned times, distances, phone numbers, and MapCodes.

```yaml
typography:
  family:
    sans: '"Noto Sans TC", "PingFang TC", -apple-system, sans-serif'
    display: '"Noto Sans TC", "PingFang TC", -apple-system, sans-serif'
    headline: '"Noto Sans TC", "PingFang TC", -apple-system, sans-serif'
    body: '"Noto Sans TC", "PingFang TC", -apple-system, sans-serif'
    label: '"Noto Sans TC", "PingFang TC", -apple-system, sans-serif'
    serif-stamp: '"Noto Serif TC", "Songti TC", serif'
    mono: '"Space Mono", ui-monospace, SFMono-Regular, Menlo, Consolas, monospace'
    mono-numeric: "tabular-nums"

  scale:
    display-card:
      font-family: display
      font-size: "28px"
      font-weight: 700
      line-height: 1.35
    headline-md:
      font-family: headline
      font-size: "22px"
      font-weight: 700
      line-height: 1.35
    headline-sm:
      font-family: headline
      font-size: "18px"
      font-weight: 700
      line-height: 1.4
    title-md:
      font-family: sans
      font-size: "18px"
      font-weight: 500
      line-height: 1.5
    body-md:
      font-family: body
      font-size: "16px"
      font-weight: 400
      line-height: 1.65
    label-md:
      font-family: label
      font-size: "14px"
      font-weight: 500
      line-height: 1.4
    label-sm:
      font-family: label
      font-size: "12px"
      font-weight: 500
      line-height: 1.3
    mono-md:
      font-family: mono
      font-size: "14px"
      font-weight: 400
      line-height: 1.4
      font-variant-numeric: "tabular-nums"
    mono-sm:
      font-family: mono
      font-size: "12px"
      font-weight: 400
      line-height: 1.3
      font-variant-numeric: "tabular-nums"
```

## Layout, Spacing, Radius, Elevation & Motion

```yaml
layout:
  mobile-max: "390px"
  touch-target-min: "44px"
  safe-area:
    top: "env(safe-area-inset-top, 0px)"
    bottom: "env(safe-area-inset-bottom, 0px)"
    left: "env(safe-area-inset-left, 0px)"
    right: "env(safe-area-inset-right, 0px)"

spacing:
  gutter-xs: "4px"
  gutter-sm: "8px"
  gutter-md: "12px"
  gutter-lg: "16px"
  gutter-xl: "24px"
  section: "32px"
  page-margin: "20px"

radius:
  sm: "4px"
  DEFAULT: "8px"
  md: "8px"
  photo: "6px"          # Bottom Sheet horizontal photo strip only
  photo-mounted: "0px"  # Sharp right-angle mounting for stamp grid & magazine posters
  lg: "12px"
  xl: "16px"
  sheet: "16px"
  full: "9999px"

elevation:
  none: "none"
  sheet: "0 -4px 20px rgba(30, 30, 27, 0.08)"
  sheet-border-top: "1px solid #E3DED4"

motion:
  state-change: "120ms ease-out"
  surface-enter: "200ms cubic-bezier(0.2, 0, 0, 1)"
```

### Layout & Interaction Rules

- **Mobile-First One-Handed Ergonomics**: Design baseline is `390px` viewport width. Primary controls sit within comfortable thumb reach, and every interactive target meets a minimum `44x44px` hit area.
- **iOS Standalone PWA Safe Area**: Do not apply `env(safe-area-inset-top)` or `env(safe-area-inset-bottom)` on `html` or `body`, which would create white bands above full-bleed Edo banners. Instead, reserve `safe-area-top` inside the top regional banner and `safe-area-bottom` inside the fixed bottom navigation dock and Bottom Sheet container.
- **Elevation**: Standard cards and list items stay flat with no shadow, no backdrop blur, and no gradients. Only the Bottom Sheet overlay may use the subtle top boundary shadow paired with its `1px` hairline top border.
- **Corner Radius Distinction**: Use `photo` (`6px`) solely inside the Bottom Sheet horizontal photo strip. Use `photo-mounted` (`0px`) for crisp, magazine-mounted photographs in the stamp collection grid and exported posters.
- **Reduced Motion**: Honor `prefers-reduced-motion: reduce` by removing or flattening transitions and animations.

## Hybrid Stamp & Japanese Magazine Poster Specification

The **旅の印** collection and poster exporter follow editorial print aesthetics rather than boxed card widgets:

- **De-carded Hairline Grid**: Arrange stamp cells on a `1px` `border-hairline` (`#E3DED4`) matrix drawn directly onto the Washi paper (`#F8F6F1`) background—no floating card boxes or shadows.
- **Kanji Straddle & Corner Stamps**: Render circular and square Kanji stamps using `serif-stamp` (`"Noto Serif TC", "Songti TC", serif`). On stamped-with-photo cells, position the stamp so it overlaps the mounted photo corner (`photo-mounted: 0px`) like a real ink seal bridging photo and paper.
- **Unstamped Slot Treatment**: Empty slots display a dashed `stone-muted` (`#9A948A`) frame and quiet placeholder label to invite collection without competing against completed stamps.
- **Poster Formats & Ratios**: Export via Canvas 2D in `9:16` (Stories) and `4:5` (Feed). Vertical titles are drawn character-by-character; optional captions enforce a max width to avoid colliding with seals and are omitted completely when left blank.
- **Three Editorial Layouts**:
  1. **Airy Editorial (空氣感畫報)**: Generous Washi margins, sharp right-angle hero photo, vertical `serif-stamp` title on the side column, and subtle metadata strip below.
  2. **Full-Bleed Cover (滿版封面)**: Edge-to-edge photograph with a bottom-up dark scrim for legibility, magazine masthead/date line in `mono`, and a corner Kanji seal anchored in the margin-safe zone.
  3. **Contact Sheet / Film Proof (底片印樣)**: Multi-frame grid of `photo-mounted: 0px` square/landscape proofs separated by crisp hairline rules and aligned `mono-sm` (`tabular-nums`) frame indices, finished with a single straddling seal.

## Accessibility & Contrast

- Maintain strong contrast on primary readable text (`on-surface` `#1E1E1B` on `surface` `#F8F6F1` and `surface-card` `#FFFFFF`, and `on-surface-muted` `#6E6960` on `surface-completed` `#F1EDE5`).
- Pair category tint backgrounds (`dining-tint`, `sightseeing-tint`, `transit-tint`) exclusively with their matching `on-*-tint` foreground inks, and solid category pills with `on-dining` / `on-sightseeing` / `on-transit` (`#FFFFFF`).
- Never rely solely on color to convey state; pair colors with labels, iconography (e.g., micro `P` parking badge), or border style (dashed vs. solid).
