# Tonalis Brand Kit

**Owner & Creator:** Tofeek Poswal ([@officialtofeekposwal](https://github.com/officialtofeekposwal))  
**Repository:** https://github.com/officialtofeekposwal/tonalis

---

## Brand Identity

**Tonalis** is a dark-first music client built around clean geometric precision, expressive album-art theming, and hi-res audio playback.

### Visual Overview

![Tonalis Brand Sheet](brand/tonalis-brand-sheet.png)

---

## Logo Suite (Symmetric Sonic-Orbit)

The **Tonalis** mark is a vertically and horizontally symmetric concentric-arc **Sonic-Orbit** emblem (`±60°` opposing arcs at `R=76` and `R=132` inside a `R=192` disc).

| Asset | File | Usage |
|---|---|---|
| Primary App Mark (SVG) | [`brand/tonalis-mark.svg`](brand/tonalis-mark.svg) | App icon, avatars, badges |
| Transparent Mark (SVG) | [`brand/tonalis-mark-transparent.svg`](brand/tonalis-mark-transparent.svg) | Splash screens, overlays, adaptive foreground |
| Horizontal Wordmark (SVG) | [`brand/tonalis-wordmark.svg`](brand/tonalis-wordmark.svg) | Docs, headers, landing pages |
| App Icon 512px (PNG) | [`brand/tonalis-icon-512.png`](brand/tonalis-icon-512.png) | Store listings & high-res exports |
| Construction Sheet (PNG) | [`brand/tonalis-construction.png`](brand/tonalis-construction.png) | Concentric-circle geometry reference |
| Icon Variants Sheet (PNG) | [`brand/tonalis-variants.png`](brand/tonalis-variants.png) | Approved Coral / Obsidian / White pairings |
| Brand Kit Sheet (PNG) | [`brand/tonalis-brand-sheet.png`](brand/tonalis-brand-sheet.png) | Full brand overview |
| README Header Logo | [`Logo.png`](Logo.png) | GitHub README header |
| Design Tokens | [`brand/tokens.json`](brand/tokens.json) | Programmatic colors, typography, radii |

### Logo Guidelines
- **Clear space:** Maintain at least `20%` of the disc diameter around the mark on all sides.
- **Minimum size:** `16×16 px` (favicon/extension) with simplified squircle padding.
- **Approved pairings:** Signal Coral on Obsidian, Obsidian on Signal Coral, or Pure White on Signal Coral/Obsidian.
- **Do not:** Stretch, tilt/rotate the symmetric arcs, add drop shadows to the flat mark, or recolor outside the approved palette.

---

## Color Palette

| Token | Hex | RGB | Usage |
|---|---|---|---|
| `brand.signalCoral` | `#FF3B5C` | `255, 59, 92` | Primary brand accent, active controls, mark |
| `surface.obsidian` | `#0B0B10` | `11, 11, 16` | Primary dark canvas & icon background |
| `surface.charcoal` | `#14141C` | `20, 20, 28` | Cards, sheets, navigation bars |
| `surface.elevated` | `#1C1C28` | `28, 28, 40` | Modals, hover states, dividers |
| `text.primary` | `#F7F7FA` | `247, 247, 250` | Headings, wordmark, primary copy |
| `text.secondary` | `#9A9AA8` | `154, 154, 168` | Subtitles, metadata, secondary labels |

---

## Typography

- **Display / Wordmark:** `Plus Jakarta Sans` / `Space Grotesk` (Bold `700`, tracking `-0.025em`)
- **UI & Body:** `Inter` (Regular `400`, Medium `500`, SemiBold `600`)
- **Audio Telemetry / Mono:** `JetBrains Mono` (sample rate, bit depth, codec stats)
