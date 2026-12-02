# Android Adaptive Icon & Play Store Spec

## Adaptive Icon Layers (`108×108 dp` canvas, `432×432 px` xxxhdpi)
- **Safe Zone:** Center `66×66 dp` (`264×264 px`). All Sonic-Orbit disc geometry must remain inside `66×66 dp` so circular, squircle, and teardrop OEM masks never clip the outer edge.
- **Background Layer (`ic_launcher_background.xml`):** Solid `#0B0B10` (Obsidian).
- **Foreground Layer (`ic_launcher_foreground.xml`):** Signal Coral `#FF3B5C` disc (`R=116` on `432×432` canvas) with transparent cutouts (`±60°` arcs at `R=46` and `R=80`, `16px` stroke).
- **Monochrome Layer (`ic_launcher_monochrome.xml`):** Single-color `#FFFFFF` Sonic-Orbit disc for Android 13+ themed icons.

## Play Store Icon (`play-store-512.png`)
- Dimensions: `512×512 px`, 32-bit PNG, no alpha transparency on outer corners (Google Play applies its own rounded mask; full-bleed `#0B0B10` canvas with centered `#FF3B5C` Sonic-Orbit disc at `R=168`).
