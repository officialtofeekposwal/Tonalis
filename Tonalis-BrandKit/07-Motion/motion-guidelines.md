# Motion Guidelines

## Animation Style
Fluid, spring-inspired, and physics-grounded—matching the responsiveness of a hardware audio console. Never bouncy or sluggish.

## Durations
- **Micro-interactions (toggles, icon state, press):** `120 ms`
- **Standard transitions (sheets, mini-player expand, tab switch):** `260 ms`
- **Hero / Now-Playing expansion:** `360 ms`
- **Lyrics line highlight:** `220 ms`

## Easing Curves (Flutter)
- **Standard Enter/Exit:** `Cubic(0.22, 1.0, 0.36, 1.0)` (fast out, smooth settle)
- **Decelerate (Sheet open):** `Curves.easeOutCubic`
- **Exit (Dismiss):** `Curves.easeInCubic`

## Example Transitions
1. **Mini-Player → Full Now Playing:** Shared-element `Hero` on album art (`12 dp` → `24 dp` radius) + vertical slide (`360 ms`, `Cubic(0.22, 1.0, 0.36, 1.0)`).
2. **Play/Pause Morph:** `AnimatedSwitcher` scale + crossfade (`120 ms`).
3. **Dynamic Theme Shift:** `AnimatedContainer` background color lerp (`450 ms`, `Curves.easeInOut`) when track changes.
