# Notice 101 assessment checklist

Based on the original four-page assessment brief and its wireframes. Page numbers below refer to that PDF. A requirement is **Verified** when a source inspection, command, or automated test supports it. **Implemented** identifies code present with narrower verification. **Partially verified** indicates a remaining evidence gap. **Pending** indicates work or evidence still needed.

| Brief | Requirement | Status | Evidence or next check |
| --- | --- | --- | --- |
| pp. 1–3 | Scannable single-screen board, inline expansion, no detail route | Verified | One GoRouter route and widget coverage for the expanded body. |
| pp. 1–3 | Read and unread distinction without color alone | Verified | New badge, font weight, and semantic labels in the card. Widget checks and the phone board show the badge. Screen-reader and contrast audits remain open. |
| pp. 2–3 | All and Unread chips, unread count, and empty Unread view | Verified | Controller and widget checks cover filters, count, and caught-up view. |
| pp. 2–3 | Skeletons for the five-second load delay | Verified | Timed widget test, five-second GET configuration, and [phone skeleton](../screenshots/04-loading-en-light.png). |
| pp. 2–3 | Empty response and visible empty UI | Verified | Debug toggle, empty-list swipe test, and [phone empty view](../screenshots/05-empty-en-light.png). |
| p. 2 | Offline error and Retry after reconnect | Verified | Wi-Fi was disabled on the phone while mobile data was off. After Wi-Fi returned, Retry restored the board. [Offline](../screenshots/06-offline-en-light.png) · [Recovered](../screenshots/06b-retry-recovered-en-light.png). |
| pp. 2–3 | Pull-to-refresh | Verified | Widget verifies the empty-list gesture. Controller tests cover refresh failure and preserving the currently expanded Unread card. |
| pp. 2–3 | Immediate mark-as-read on open, bulk mark-all, rollback and Retry, double-tap protection | Verified | Controller and widget tests cover optimistic counts, failed single and bulk saves, retry, duplicate taps, and overlapping operations. |
| pp. 3–4 | Repository, local API contracts, and in-memory read flags | Verified | Dio adapter and data tests cover all four required routes. The swipe bonus adds an unread mutation. |
| pp. 3–4 | Read state survives restart | Verified | Repository restart test and physical force-stop/relaunch retained the previously read notice and reduced count. |
| p. 3 | Twelve bilingual fictional notices and deterministic debug failures | Verified | Seed parsing and one-shot failure tests. The five starter records are included with seven fictional additions. |
| p. 3 | Stable Flutter, Dart 3, Riverpod annotation codegen, GoRouter, Dio, Freezed | Verified | Tested on Flutter 3.50.2 stable and Dart 3.14.2. Package pins and generated files are tracked. |
| p. 3 | Feature-first data/domain/presentation and no screen-to-data imports | Verified | Source inspection confirms domain interface use and dependency wiring in core. |
| p. 3 | English and Bengali via easy_localization | Verified | Matching catalogs and widget coverage in both languages, including 200% Bengali text scaling. [Phone capture at 200%](../screenshots/11-large-text-bn.png). |
| pp. 1, 3 | Theme-managed colors and spacing, light and dark mode | Verified | Theme tokens, dark-theme widget check, and [Dark on the phone](../screenshots/08-notices-en-dark.png). |
| p. 3 | Mock data only, no real API keys | Verified | Local Dio adapter and scoped source scan. Attachment links are fictional previews. |
| p. 3 | Bonus category filters | Verified | Filter provider coverage and matching chips in the UI. |
| p. 3 | Bonus swipe with Undo | Verified | Widget audit exercised swipe and Undo. Controller regression covers swipe rollback during bulk save. |
| p. 3 | Bonus attachment chip | Verified | Widget test finds the chip after expanding a notice with a link. |
| p. 3 | Three meaningful Git commits | Verified | Six local commits exist through `55856e1` and organize the assessment work. |
| p. 3 | Clean analyzer and formatted Dart code | Verified | Final checks succeeded. |
| p. 3 | README explains setup, decisions, cuts, and future work | Implemented | [Project README](../README.md). |
| p. 3 | README links individual AI prompts | Partially verified | Recovered prompts are listed individually. Unavailable historical prompts are disclosed. [AI usage log](AI_PROMPTS.md). |
| pp. 1–3 | Every screen and relevant state captured on one phone | Verified | Twelve PNGs captured on one realme RMX3750 Android phone. [Screenshot index](../README.md#screenshots-and-30-second-demo). |
| p. 3 | 30-second phone screen recording | Verified | [Native phone recording](../demo/notice101-demo.mp4), trimmed and measured at exactly 30 seconds. |

## Brief interpretation

Pages 2 and 3 explicitly require a five-second loading demonstration. The mock API example on page 3 also mentions roughly half a second. The app uses five seconds for GET and roughly half a second for POST. The debug empty switch provides the empty-state demonstration without requiring a source edit.

## Technical verification

Executed on 11 December 2026 on Windows from a fresh export of the staged application source and its tracked lockfile.

| Command | Result |
| --- | --- |
| `flutter --version` | Flutter 3.50.2 stable, framework revision `7ba05ddf9b`, Dart 3.14.2. |
| `flutter pub get --enforce-lockfile` | Succeeded. Pub listed 14 newer versions outside current constraints. |
| `dart format --output=none --set-exit-if-changed lib test` | 59 files checked, zero changes. |
| `flutter analyze` | Zero issues. |
| `flutter test` | 26 passed, 0 failed. |
| `flutter build apk --debug` | Succeeded. Output at `build/app/outputs/flutter-apk/app-debug.apk`. |
| `flutter build apk --release` | Succeeded. Output at `build/app/outputs/flutter-apk/app-release.apk`. |

Both Android builds warned about the Kotlin Gradle plugin's compatibility with future Flutter versions. The release build warned about the Cupertino icon font and uses debug signing. Physical-phone evidence comes from the Android debug APK. The Android release APK was built. The iOS target was inspected on Windows and still requires a macOS/Xcode build.
