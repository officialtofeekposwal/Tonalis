# Tonalis — Complete Technical Audit & Project Breakdown

> **Audit Target:** `tonalis-repo` (`https://github.com/officialtofeekposwal/tonalis`)  
> **Note:** This repository is a **Kotlin Multiplatform + Jetpack Compose + Android/TV/Wear OS + React/TypeScript Web + Go Backend + C++/JNI Native** project (not a Flutter project; `pubspec.yaml`, `lib/`, and `ios/` are **Not found**, except for the standalone Flutter Material 3 design tokens in `Tonalis-BrandKit/10-Design-Tokens/`).

---

## 1. OVERVIEW

- **App Name:** Tonalis (`settings.gradle.kts`, `app/build.gradle.kts`)
- **Purpose:** Dark-first, hi-res audio & YouTube Music streaming client with lossless FLAC/ALAC playback, bit-perfect USB DAC output, word-synced lyrics, on-device Automix, Listen Together parties, and multi-device companions.
- **Platforms:**
  - Android Phone (`app/`)
  - Android TV (`tv/`)
  - Wear OS (`wearos/`)
  - Desktop/JVM Shared (`shared/`, `sharedUi/`)
  - Web App & Browser Extension (`web/app/`, `web/extension/`)
  - Listen Together Party Server (`backend/`)
  - iOS: **Not found**
- **Version:** `versionCode = 43`, `versionName = "1.10.1"` (`build.gradle.kts`) | Web extension `0.4.4` (`web/extension/package.json`)
- **License:** GNU General Public License v3.0 (`LICENSE`, `README.md`)
- **Languages & Frameworks:**

| Stack | Version | Proof / File |
|---|---|---|
| Kotlin / KMP | `2.3.20` | `build.gradle.kts` |
| Compose Multiplatform | `1.10.3` | `build.gradle.kts` |
| Jetpack Compose BOM | `2024.12.01` (`foundation:1.10.0`) | `app/build.gradle.kts` |
| Android Gradle Plugin (AGP) | `8.10.1` (with `r8:8.13.23` override) | `build.gradle.kts` |
| Java / JVM Target | `17` | `app/build.gradle.kts`, `shared/build.gradle.kts` |
| CMake / Native C++ | `3.22.1` | `app/build.gradle.kts`, `app/src/main/cpp/CMakeLists.txt` |
| React / TypeScript / Vite | React `^19.3.1`, TS `^7.0.2`, Vite `^8.3.4` | `web/app/package.json` |
| WXT (Browser Extension) | `^0.21.4` | `web/extension/package.json` |
| Go (Backend) | `1.27.0` | `backend/go.mod` |
| Flutter / Dart | **Not found** (app codebase); tokens in `Tonalis-BrandKit/10-Design-Tokens/` | `Tonalis-BrandKit/10-Design-Tokens/app_theme.dart` |

- **Repository Scale (Tracked Files):**
  - **Total tracked files:** `1,615`
  - **Code breakdown:** Kotlin `825` files (`243,725` lines), XML `156` (`39,669` lines), TypeScript/TSX `193` (`27,242` lines), C/C++ `44` (`13,829` lines), Go `18` (`4,961` lines), Gradle `.kts` `7` (`1,587` lines).
  - **Screens:** `19` phone screen/sheet files (`app/src/main/java/com/music/tonalis/ui/screens/`), `7` shared multiplatform screens (`sharedUi/src/jvmSharedMain/kotlin/com/music/tonalis/ui/screens/`), `8` TV screens (`tv/src/main/java/com/music/tonalis/ui/tv/screens/`), `3` Wear OS UI screens (`wearos/src/main/java/com/music/tonalis/wear/ui/`).

---

## 2. UI & DESIGN

- **Design System:** Material 3 (`androidx.compose.material3:material3`, `app/build.gradle.kts`) combined with custom iOS-inspired frosted-glass / liquid-glass components (`app/src/main/java/com/music/tonalis/ui/components/LiquidGlass.kt`, `IosSwitch.kt`, `IosMenu.kt`, `backdrop/`).
- **Theme Setup:**
  - Dynamic artwork-driven Material palette via `androidx.palette:palette-ktx:1.0.0` (`app/build.gradle.kts`) and animated mesh gradients (`sharedUi/src/jvmSharedMain/kotlin/com/music/tonalis/ui/player/MeshGradient.kt`).
  - Progressive/frosted blur via `dev.chrisbanes.haze:haze:1.3.1` & `haze-materials:1.3.1` (API 31+ `RenderEffect`, scrim fallback on API 26–30; `app/build.gradle.kts`).
  - Brand kit tokens & guidelines defined in `BRAND_KIT.md`, `brand/tokens.json`, and `Tonalis-BrandKit/`.
- **Reusable Components (`app/src/main/java/com/music/tonalis/ui/components/`):**
  - `FloatingBottomBar.kt`, `FrostedTopBar.kt`, `GlassNavBar.kt`, `MiniPlayer.kt`, `LiquidGlass.kt`, `IosSwitch.kt`, `IosMenu.kt`, `HeldContextMenu.kt`, `QrCode.kt`, `RemoteArtwork.kt`, `DownloadManagerSheet.kt`, `PlaylistPickerSheet.kt`, `SongActionsMenu.kt`, `AudioPipelineDialog.kt`, `DacVolumeHud.kt`, `UpdateAvailableDialog.kt`, `backdrop/*` (custom `RuntimeShader` & `RenderEffect` blur/lens pipeline).
- **Icons, Assets & Animations:**
  - `androidx.compose.material:material-icons-extended` (`app/build.gradle.kts`)
  - SF Symbols (`com.github.cosmictaserdev-creator.Jetpack_SF_Symbols:sfsymbols-android:1.1.1`)
  - Custom vector icons (`sharedUi/src/jvmSharedMain/kotlin/com/music/tonalis/ui/icons/TonalisIcons.kt`)
  - Coil 3 (`coil-compose:3.0.4`, `coil-network-okhttp:3.0.4`, `coil-svg:3.0.4`) for PNG/SVG artwork & artist signatures.
  - Lottie: **Not found** (motion uses Compose animations & Media3 HLS canvas video in `CanvasArtworkPlayer`).
- **Responsive / Adaptive Layout:**
  - Dedicated `LandscapePlayer.kt` (`sharedUi/.../ui/player/LandscapePlayer.kt`), orientation-unlocked manifest (`app/src/main/AndroidManifest.xml`), plus dedicated `tv/` (D-pad TV UI) and `wearos/` (round watch UI) modules.

---

## 3. INTERFACE & NAVIGATION

- **Navigation System:** Jetpack Navigation Compose (`androidx.navigation:navigation-compose:2.8.5`, `app/build.gradle.kts`) hosted via `app/src/main/java/com/music/tonalis/ui/AndroidAppUiHost.kt` and `MainActivity.kt`. Web uses `react-router` `^8.4.0` (`web/app/package.json`).

| Screen / Component | File Path | Purpose |
|---|---|---|
| Home | `sharedUi/.../ui/screens/HomeScreen.kt` | Personalized shelves, quick picks, recent items |
| Explore | `sharedUi/.../ui/screens/ExploreScreen.kt` | New releases, charts, moods & genres |
| Search | `sharedUi/.../ui/screens/SearchScreen.kt` | Unified search across YouTube Music & local/sources |
| Library | `sharedUi/.../ui/screens/LibraryScreen.kt` | Saved albums, playlists, artists, local & offline tabs |
| Mixes | `sharedUi/.../ui/screens/MixesScreen.kt` | Auto-generated mixes & radio |
| Now Playing | `sharedUi/.../ui/player/NowPlayingScreen.kt` | Full-screen player, artwork, canvas, lyrics, queue |
| Detail | `app/.../ui/screens/DetailScreen.kt` | Album, artist, and playlist detail view |
| History | `app/.../ui/screens/HistoryScreen.kt` | Listening history |
| Equalizer | `app/.../ui/screens/EqualizerScreen.kt` | System & DSP equalizer controls |
| Listen Together | `app/.../ui/screens/ListenTogetherScreen.kt` | Real-time party rooms, QR/link invite |
| Sources | `app/.../ui/screens/SourcesScreen.kt` | Pluggable JS source modules & health checks |
| Account & Scrobbling | `app/.../ui/screens/AccountAndScrobblingScreen.kt` | Google, Last.fm, ListenBrainz sign-in |
| Discord | `app/.../ui/screens/DiscordScreen.kt` | Discord Rich Presence auth & config |
| Spotify Library / Auth | `app/.../ui/screens/SpotifyLibraryScreen.kt`, `SpotifyCanvasAuthScreen.kt` | Spotify playlists, Liked Songs & Canvas auth |
| Drive Backup & Devices | `app/.../ui/screens/DriveBackupScreen.kt`, `DriveDevicesScreen.kt` | Google Drive cloud backup/restore |
| Wear OS Settings | `app/.../ui/screens/WearOsSettings.kt` | Watch pairing & APK sideload installer |
| Settings | `app/.../ui/screens/SettingsSheet.kt` | App preferences, audio pipeline, updates |
| TV Screens (8) | `tv/.../ui/tv/screens/TvHomeScreen.kt` (+ Explore, Search, Library, Detail, Artist, Settings) | Android TV 10-foot UI |
| Wear OS UI (3) | `wearos/.../wear/ui/WearApp.kt`, `NowPlayingScreen.kt`, `ListScreens.kt` | Watch playback & library |

- **Gestures, Sheets & Dialogs:** Bottom sheets (`SettingsSheet.kt`, `DownloadManagerSheet.kt`, `PlaylistPickerSheet.kt`, `AudioOutputSheet.kt`, `LyricsProviderSheet.kt`, `LyricsOffsetSheet.kt`), Compose-richtext markdown dialogs (`UpdateAvailableDialog.kt`), held context menus (`HeldContextMenu.kt`), and custom lyrics/player gestures (`LyricsControlsGesture.kt`).

---

## 4. ARCHITECTURE & SYSTEM

- **Architecture Pattern:** Multi-module **KMP + Feature/Layer hybrid** (`shared/` for domain & cross-platform logic, `sharedUi/` for shared Compose UI, `app/` for Android platform services/data/UI, `tv/` & `wearos/` for form-factor targets, `native/` for C++ DSP/ONNX/FFmpeg, `backend/` for Go server, `web/` for React/WXT).
- **State Management:** Kotlin Coroutines + `StateFlow` / Compose state (`MainViewModel.kt`, `shared/`). Web uses `zustand` `^5.0.15` + `@tanstack/react-query` `^5.104.3` (`web/app/package.json`).
- **Dependency Injection:** **Manual / Application-scoped wiring** (`TonalisApplication.kt`). Hilt (`@HiltAndroidApp`) and Koin (`startKoin`) are **Not found**.
- **Background Tasks, Services & Platform Channels (`app/src/main/AndroidManifest.xml`):**
  - `PlaybackService` (`MediaLibraryService` / `MediaSessionService`, `foregroundServiceType="mediaPlayback"`) — background audio, lockscreen/notification media controls, Android Auto (`automotive_app_desc`).
  - `DownloadService` (`foregroundServiceType="dataSync"`) — persistent offline track downloads.
  - `WorkManager` (`work-runtime-ktx:2.10.1` + `SystemForegroundService`) — scheduled playlist sync (`PlaylistSync.kt`).
  - `WearCommandService` (`WearableListenerService`) — phone ↔ watch Data Layer commands & audio streaming (`wearos/protocol/.../WearProtocol.kt`).
  - `MediaButtonReceiver` & `PlaylistSyncApproval` broadcast receivers.

---

## 5. DATA & STORAGE

- **Local Database:** Room / Drift / Hive / SQLiteOpenHelper are **Not found** in `app/`.
- **Local Persistence:**
  - `EncryptedSharedPreferences` (`androidx.security:security-crypto:1.1.0-alpha06` in `app/.../auth/EncryptedPrefs.kt`) for tokens/credentials.
  - Standard `SharedPreferences` + `kotlinx.serialization` JSON persistence (`AppSettings.kt`, `SearchHistory.kt`, `OfflinePlaylists.kt`, `LocalPlaylistStore.kt`, `LastPlayed.kt`, `Downloads.kt`, `SourceRegistry.kt`, `ListenTogether.kt`).
  - ExoPlayer / Media3 `AudioCache.kt` for media caching.
  - Web uses IndexedDB via `idb` `^8.0.4` (`web/app/package.json`).
- **Backend / APIs / Network:**
  - **Listen Together Server (`backend/`):** Go `1.27.0` + `gorilla/websocket v1.5.3` (`backend/go.mod`, `backend/main.go`).
  - **YouTube Music / Streams:** `innertubex-android:v0.7.0` + stripped `NewPipeExtractor:v0.26.3` + `Ktor 3.5.2` (`app/build.gradle.kts`).
  - **Pluggable Sources:** QuickJS VM (`quickjs-kt-android:1.0.14`) executing JS source modules.
  - **Integrations:** Google Drive REST backup (`DriveAuth.kt`, `DriveBackup.kt`), Discord Gateway WebSocket RPC (`DiscordRPC.kt`), Last.fm & ListenBrainz scrobbling (`LastFM.kt`), Spotify playlist/Canvas (`SpotifyCanvas.kt`), SMB2/3 shares (`smbj:0.15.0`).

---

## 6. FEATURES

| Module / Area | What It Does | Key Files | Key Packages |
|---|---|---|---|
| Streaming & Extraction | YouTube Music browse/search + ciphered stream resolution | `app/.../data/innertube/*`, `app/build.gradle.kts` | `innertubex-android`, `NewPipeExtractor`, `ktor`, `rhino` |
| Hi-Res & Native Audio | FLAC/ALAC/AC-4/Atmos decoding, gapless crossfade, USB DAC bit-perfect output | `app/.../playback/*`, `app/src/main/cpp/bitperfect/*`, `androidx/media3/decoder/ffmpeg/*` | `media3-exoplayer:1.11.0`, custom `libffmpegJNI.so` |
| On-Device Automix | Beat/downbeat detection, vocal tracking, tempo-stretching transitions | `shared/.../playback/smart/*`, `native/analyzer/*`, `native/loopmix/*` | `onnxruntime-android-1.28.0-automix.aar`, `signalsmith-stretch` |
| Lyrics & Translation | Word/syllable-synced lyrics from multiple providers + translation | `sharedUi/.../ui/player/LyricClock.kt`, `docs/LYRICS_TRANSLATION.md` | `ktor`, `kotlinx.serialization` |
| Offline & Playlist Sync | Track downloads with metadata + WorkManager auto-sync | `app/.../download/Downloads.kt`, `PlaylistSync.kt` | `work-runtime-ktx:2.10.1` |
| Listen Together (Jam) | Real-time synced party rooms via WebSocket + QR invite | `backend/main.go`, `app/.../data/listentogether/*`, `QrCode.kt` | `gorilla/websocket`, `zxing:core:3.5.3` |
| Integrations & Backup | Google Drive backup, Discord RPC, Last.fm, Spotify, SMB shares | `app/.../data/backup/*`, `discord/*`, `scrobbling/*` | `smbj:0.15.0`, `play-services-auth:21.3.0` |
| Cast, TV & Wear OS | Google Cast sender, Android TV app, Wear OS companion + ADB installer | `tv/*`, `wearos/*`, `app/.../wear/WatchInstaller.kt` | `play-services-cast-framework`, `play-services-wearable`, `libadb-android` |
| Web & Extension | React 19 web player + WXT browser extension | `web/app/*`, `web/extension/*` | `react`, `zustand`, `hls.js`, `shaka-player`, `youtubei.js`, `wxt` |

- **Half-built / TODOs:** Only `8` `TODO` comments in the repo (`LayerBackdrop.kt:70`, `native/ffmpeg/ffmpeg_jni.cc:259`, and `6` in vendored `native/third_party/signalsmith-*`). No unfinished feature stubs found in `app/` UI.

---

## 7. PACKAGES & DEPENDENCIES

| Package | Version | Purpose | Where Used |
|---|---|---|---|
| `androidx.compose:compose-bom` (+ `foundation`) | `2024.12.01` (`1.10.0`) | Material 3 UI & overscroll | `app/build.gradle.kts`, `tv/build.gradle.kts` |
| `androidx.media3:media3-*` | `1.11.0` | Playback, session, HLS, DASH, Transformer | `app/build.gradle.kts`, `app/.../playback/` |
| `io.coil-kt.coil3:coil-*` | `3.0.4` | Image & SVG loading | `app/build.gradle.kts`, `RemoteArtwork.kt` |
| `dev.chrisbanes.haze:haze*` | `1.3.1` | Frosted glass blur | `app/build.gradle.kts`, `LiquidGlass.kt` |
| `io.ktor:ktor-client-*` | `3.5.2` | HTTP & WebSocket client | `app/build.gradle.kts`, `DiscordRPC.kt` |
| `com.github.MetrolistGroup.innertubex:innertubex-android` | `v0.7.0` | YouTube Music client catalog | `app/build.gradle.kts` |
| `TeamNewPipe:NewPipeExtractor` (stripped) | `v0.26.3` | YouTube stream/n-param resolution | `app/build.gradle.kts` |
| `io.github.dokar3:quickjs-kt-android` | `1.0.14` | JS plugin runtime | `app/build.gradle.kts` |
| `com.hierynomus:smbj` | `0.15.0` | SMB2/3 LAN file shares | `app/build.gradle.kts` |
| `onnxruntime-android-1.28.0-automix.aar` | `1.28.0` (custom) | On-device beat/vocal ML inference | `app/libs/`, `app/build.gradle.kts` |
| `androidx.security:security-crypto` | `1.1.0-alpha06` | EncryptedSharedPreferences | `app/build.gradle.kts`, `EncryptedPrefs.kt` |
| `com.github.MuntashirAkon:libadb-android` | `3.1.1` | Wireless ADB watch APK install | `app/build.gradle.kts`, `WatchInstaller.kt` |
| `com.google.android.gms:play-services-*` | Cast `22.2.0`, Wear `20.0.1`, Auth `21.3.0` | Cast, Wear OS, Google Drive auth | `app/build.gradle.kts` |
| `github.com/gorilla/websocket` | `v1.5.3` | Listen Together WebSocket server | `backend/go.mod` |

- **Dependency Risks:**
  - `androidx.security:security-crypto:1.1.0-alpha06` is an alpha artifact (and deprecated upstream in newer Jetpack releases).
  - `NewPipeExtractor` is pinned to `v0.26.3` with a custom Gradle `Jar` task stripping `Utils.class` (`app/build.gradle.kts:282-293`), and `Jetpack_SF_Symbols` uses `isTransitive = false` (`app/build.gradle.kts:366-368`).
  - `r8` is manually overridden to `8.13.23` in `build.gradle.kts:32` to work around a debug dex register-allocation bug in AGP `8.10.1`.

---

## 8. COMPATIBILITY & BUILD

- **SDKs (`app/build.gradle.kts`, `tv/build.gradle.kts`, `wearos/build.gradle.kts`):**
  - Phone (`app/`) & TV (`tv/`): `compileSdk = 37`, `minSdk = 26` (Android 8.0), `targetSdk = 36`.
  - Wear OS (`wearos/`): `compileSdk = 36`, `minSdk = 30`, `targetSdk = 36`.
  - Shared KMP (`shared/`, `sharedUi/`): `compileSdk = 36`, `minSdk = 26`.
  - iOS: **Not found**.
- **Build & ABIs:**
  - Java/Kotlin JVM `17`, CMake `3.22.1`.
  - ABI splits: `armeabi-v7a`, `arm64-v8a`, `x86_64` + Universal APK (`app/build.gradle.kts:114-121`).
  - Product Flavors (`env` dimension): `dev` (`com.dev.tonalis`, `"Tonalis Dev"`) and `prod` (`com.music.tonalis`) (`app/build.gradle.kts:139-150`).
  - Signing: Reads gitignored `keystore.properties`; falls back cleanly to unsigned release if absent (`app/build.gradle.kts:18-21, 152-160`).
- **Permissions (`app/src/main/AndroidManifest.xml`):**

| Permission | Reason |
|---|---|
| `INTERNET`, `ACCESS_NETWORK_STATE` | Streaming, API calls, Wi-Fi vs cellular quality ceilings |
| `WAKE_LOCK`, `FOREGROUND_SERVICE`, `FOREGROUND_SERVICE_MEDIA_PLAYBACK` | Uninterrupted background audio playback |
| `FOREGROUND_SERVICE_DATA_SYNC` | Persistent offline downloads & WorkManager sync |
| `POST_NOTIFICATIONS` | Playback controls, download & sync notifications |
| `VIBRATE` | Haptic UI feedback |
| `MODIFY_AUDIO_SETTINGS` (+ `usb.host` optional) | USB DAC preferred mixer attributes / bit-perfect output |
| `BLUETOOTH_CONNECT`, `BLUETOOTH` (`maxSdk<=30`) | Friendly names & device types in output picker |
| `REQUEST_INSTALL_PACKAGES` | In-app self-update APK installer |
| `READ_MEDIA_AUDIO`, `READ_EXTERNAL_STORAGE` (`<=32`), `WRITE_EXTERNAL_STORAGE` (`<=28`) | Local library scan & legacy MediaStore writes |
| `READ_PHONE_STATE` (`tools:node="remove"`) | Explicitly stripped from merged manifest |

---

## 9. QUALITY & HEALTH

- **Tests:** `256` test files across unit tests (`app/src/test/`, `shared/src/commonTest/`, `shared/src/jvmTest/`, `sharedUi/src/jvmTest/`, `tv/src/test/`), Android instrumented tests (`app/src/androidTest/`), Vitest (`web/app/`), and Go tests (`backend/`). Coverage tooling (JaCoCo/Kover): **Not found**.
- **CI/CD (`.github/workflows/`):**
  - `check.yml`: Runs `./gradlew testDevDebugUnitTest`, `./gradlew assembleDevDebug`, and Go `build`/`vet`/`test`.
  - `android.yml` & `tv.yml`: Signed `assembleProdRelease` builds for Phone, Wear OS, and TV.
  - `web.yml`, `deploy-backend.yml`, `close-issue.yml`, `contributors-image.yml`, `update-contributors.yml`.
- **Security & Secrets:**
  - `android:usesCleartextTraffic="false"` (`app/src/main/AndroidManifest.xml:75`).
  - Credentials (`LASTFM_API_KEY`, `LASTFM_SECRET`, keystores) kept out of git via `local.properties` / `keystore.properties` (`app/build.gradle.kts`).
  - Tokens stored via `EncryptedSharedPreferences` (`EncryptedPrefs.kt`).
  - **Note:** `tonalis.app` / `api.tonalis.app` / `auth.tonalis.app` domains in `app/build.gradle.kts`, `AndroidManifest.xml`, and `JamInviteLink.kt` are placeholder rebrand domains and do not yet resolve to live hosted servers.
- **Accessibility:** `supportsRtl="true"`, `localeConfig` (`@xml/locales_config`), high-contrast dark surfaces; formal TalkBack/semantics audit suite: **Not found**.

---

## 10. DOCUMENTATION & ASSETS

- **Docs:** `README.md`, `CONTRIBUTING.md`, `CODE_OF_CONDUCT.md`, `SECURITY.md`, `MAINTAINERS.md`, `ADDITIONAL.md`, `BRAND_KIT.md`, `backend/README.md`, `docs/LYRICS_TRANSLATION.md`, `docs/web-app-build-prompt.md`.
- **Store & Brand Readiness:**
  - New Tonalis logo suite, construction grid, icon variants, and visual brand sheet in `brand/` and `Logo.png` / `Banner.png`.
  - Complete `Tonalis-BrandKit/` (`01-Brand-Guidelines` through `11-Store-Assets`, including `play-store-512.png`, `feature-graphic-1024x500.png`, adaptive icon PNGs, and Flutter Material 3 tokens).
  - Privacy Policy file: **Not found** (no dedicated `PRIVACY.md`).

---

## 11. SUMMARY

### Tech Stack
| Layer | Technology |
|---|---|
| Mobile / TV / Watch | Kotlin `2.3.20`, Jetpack Compose + Compose Multiplatform `1.10.3`, Media3 `1.11.0` |
| Native DSP / ML | C++ / CMake `3.22.1`, custom FFmpeg JNI (`libffmpegJNI.so`), ONNX Runtime `1.28.0`, Signalsmith Stretch |
| Networking & Plugins | Ktor `3.5.2`, InnerTubeX `v0.7.0`, NewPipeExtractor `v0.26.3`, QuickJS `1.0.14`, SMBJ `0.15.0` |
| Web & Extension | React `19.3.1`, TypeScript `7.0.2`, Vite `8.3.4`, Tailwind CSS `4.3.3`, Zustand `5.0.15`, WXT `0.21.4` |
| Backend | Go `1.27.0`, `gorilla/websocket v1.5.3` |

### Top 10 Strengths
1. True multi-target KMP architecture sharing logic (`shared/`) and UI (`sharedUi/`) across Phone, TV, Wear OS, and Desktop.
2. Audiophile-grade playback pipeline (Media3 + custom FFmpeg JNI + bit-perfect USB DAC transport).
3. On-device Automix ML (`onnxruntime` custom-trimmed AAR + Signalsmith time-stretching).
4. Strong test suite (`256` test files across Kotlin, TypeScript, C++, and Go).
5. Clean CI/CD pipelines (`check.yml`, `android.yml`, `tv.yml`, `web.yml`) with automated APK & Go verification.
6. Secure credential handling (`EncryptedSharedPreferences`, `usesCleartextTraffic="false"`, gitignored signing/API keys).
7. Well-documented build workarounds (e.g., `r8:8.13.23` override, stripped `NewPipeExtractor` jar).
8. Rich companion ecosystem (Wear OS wireless ADB installer, Google Cast, Android Auto, Discord RPC, Drive backup).
9. Pluggable QuickJS source architecture for extensible music backends.
10. Complete Tonalis rebrand + `Tonalis-BrandKit/` with SVG/PNG assets and Material 3 tokens.

### Top 10 Problems / Risks
1. Placeholder backend domains (`tonalis.app`, `api.tonalis.app`, `auth.tonalis.app`) are not live yet.
2. Legacy `androidx.security:security-crypto:1.1.0-alpha06` alpha dependency.
3. Fragile upstream pins (`compileSdk = 37` for InnerTubeX, `NewPipeExtractor` jar stripping, `r8:8.13.23` override).
4. `NowPlayingScreen` size/complexity (~5,500 dex instructions noted in `build.gradle.kts`).
5. No formal code coverage reporting (JaCoCo/Kover) in CI.
6. No dedicated `PRIVACY.md` / Privacy Policy for store submission.
7. Manual DI in `TonalisApplication.kt` increases wiring boilerplate as modules grow.
8. `SharedPreferences` + JSON file storage used instead of a typed transactional DB (Room/SQLite) for large libraries.
9. `1` TODO in `LayerBackdrop.kt` (outer transformations position bug) and `1` in `ffmpeg_jni.cc` (codec flush).
10. Real device screenshots (`1080×1920`) not yet captured in `Tonalis-BrandKit/11-Store-Assets/screenshots/`.

### Prioritized Roadmap
1. **P0 — Live Infrastructure:** Deploy `backend/` Listen Together server and update `LISTEN_TOGETHER_SERVER` / `tonalis.app` endpoints (or remove dead domain links).
2. **P0 — Store Compliance:** Add `PRIVACY.md` and capture the 5 real app screenshots for `Tonalis-BrandKit/11-Store-Assets/screenshots/`.
3. **P1 — Stability & Maintainability:** Split `NowPlayingScreen.kt` into smaller composables to eliminate the R8 register-allocation edge case.
4. **P1 — Security Hygiene:** Migrate off `security-crypto:1.1.0-alpha06` to a stable Keystore + DataStore wrapper.
5. **P2 — Quality & Data:** Add Kover/JaCoCo coverage in `check.yml` and evaluate Room/SQLite for offline library & history scaling.
