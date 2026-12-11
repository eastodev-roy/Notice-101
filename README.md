# Notice 101

A single-screen Flutter notice board for the 10 Minute School Junior Product Engineer (Flutter) assessment. Students can read notices in English or Bengali, filter unread items, and expand a notice in place.

## Features

- **Board** — All and Unread filters, unread count, a visible New badge, and inline expansion.
- **Read actions** — Opening a notice and marking all notices as read update the board immediately. A failed save rolls back and offers a localized Retry action. Read flags survive app restarts.
- **Screen states** — Loading skeleton, empty board, caught-up Unread view, load error with Retry, and pull-to-refresh.
- **Preferences** — English and Bengali content and interface, plus Light, Dark, and System themes. Notice 101 has a custom launcher icon. Language and theme preferences are saved locally.
- **Bonuses** — Category filters, swipe to toggle read state with Undo, and an attachment chip that previews a fictional URL.

## Run locally

Install Flutter stable with Dart 3, the Android SDK and platform tools, and JDK 17 or newer. The project was checked with **Flutter 3.50.2** and **Dart 3.14.2**. Use a USB-debugging-enabled Android phone or an Android emulator.

From the repository root:

```sh
flutter doctor -v
flutter pub get
flutter devices
flutter run -d <android-device-id>
```

Riverpod, Freezed, and JSON serialization outputs are tracked. After editing their annotated source, regenerate all outputs from the repository root:

```sh
dart run build_runner build
```

Run the checks and build APKs:

```sh
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test
flutter build apk --debug
flutter build apk --release
```

The Flutter suite passed **26 tests** and analysis reported **zero issues**. The release build uses debug signing for assessment installation. The full results and known warnings are in the [assessment checklist](docs/ASSESSMENT_REQUIREMENTS.md#technical-verification).

## Architecture

Flutter and Material widgets render the UI. Riverpod manages state and dependency injection, GoRouter opens the board at `/`, and Freezed models operations and state. Dio uses an in-process mock adapter, SharedPreferences stores read flags and preferences, and easy_localization loads the two locale catalogs. Connectivity Plus supplies network-interface state for the offline demo.

```text
lib/
  main.dart, app.dart             Startup and application shell
  core/                          Dependency wiring, services, navigation, and theme
  features/notices/
    domain/                      Notice entities and repository interface
    data/                        JSON models, mock transport, storage, and repository
    presentation/                Riverpod providers, UI state, and widgets
assets/
  mock/notices.json              12 fictional bilingual notices
  translations/                  English and Bengali catalogs
test/                           Unit and widget regression tests
```

The screen reads presentation providers. The controller talks to the domain repository interface. The concrete repository and adapter are selected in the composition layer.

## Mock API and read state

| Mock route | Behavior |
| --- | --- |
| `GET /notices` | Returns `server_time` and all notices from local JSON and committed read flags. |
| `GET /notices?filter=unread` | Returns the same shape filtered to unread notices. |
| `POST /notices/{id}/read` | Sets the flag to read and returns `id` and `is_read`. |
| `POST /notices/read-all` | Marks all notices read and returns the updated count. |
| `POST /notices/{id}/unread` | Supports the swipe bonus and Undo. |

GET requests wait **5 seconds** and POST requests wait approximately **500 ms**. In a **debug build**, the bug icon opens controls to fail the next load or save once, simulate an empty response, or reset the seed data and saved flags. All notice data is fictional and requests stay within the app.

The controller keeps one notice collection and derives the unread count and filters from it. It applies read changes immediately and queues refreshes and saves in request order. A failed operation restores the affected flags and exposes Retry. The bulk rollback uses the results of earlier queued writes. The repository saves confirmed flags by notice ID in SharedPreferences and merges them with seed data on startup.

## Decisions and limitations

- An opened Unread card stays visible until it is collapsed or the filter changes, including across refresh while it still exists.
- One viewport lets the header and filters scroll with content at larger text sizes. The Bengali 360 × 640 layout was checked at 200% in a widget test.
- Connectivity detection uses available network interfaces. The offline check disabled Wi-Fi while mobile data was already off, then restored Wi-Fi before Retry.
- Attachments are URL previews. A live backend, login, cross-device synchronization, and attachment downloads are outside this implementation.
- With more time, add physical-device integration tests, screen-reader and contrast checks, and tests that inject storage-write failures.

## Screenshots and 30-second demo

The evidence below was captured on one physical Android phone (realme RMX3750). [Watch the 30-second demo](demo/notice101-demo.mp4).

| State | Phone screenshot |
| --- | --- |
| Notice board | [English Light](screenshots/01-notices-en-light.png) |
| Inline expansion | [Expanded notice](screenshots/02-expanded-en-light.png) |
| Failed save and rollback | [Retry snackbar](screenshots/03-save-failed-en-light.png) |
| Loading and empty | [Skeleton](screenshots/04-loading-en-light.png) · [Empty board](screenshots/05-empty-en-light.png) |
| Offline and recovery | [Offline error](screenshots/06-offline-en-light.png) · [Board after reconnecting and tapping Retry](screenshots/06b-retry-recovered-en-light.png) |
| Empty Unread filter | [Caught up](screenshots/07-unread-caught-up-en-light.png) |
| Language, theme, and text size | [English Dark](screenshots/08-notices-en-dark.png) · [Bengali Light](screenshots/09-notices-bn-light.png) · [Bengali Dark](screenshots/10-expanded-bn-dark.png) · [Bengali at 200%](screenshots/11-large-text-bn.png) |

**AI disclosure** — The [AI usage log](docs/AI_PROMPTS.md) lists the recovered prompts individually and identifies gaps in the historical record.

**Developer** — Eastodev Roy Utso
