# AI usage log — Notice 101

This log records recoverable assessment prompts individually. The planning prompts come from the related ChatGPT planning chat. The two Antigravity prompts come from the project’s existing log. The Codex prompts and approval messages come from the project review chat and its pasted attachment.

Machine-specific paths, an author email, and personal contact information are omitted where applicable. Attachment placeholders identify material that was not available in the transcript. Original instructions and wording are otherwise retained. Job-application discussion outside the assessment is outside this log.

## AI contributions and human review

- **AI-assisted work** — ChatGPT helped prepare the implementation prompts. The Antigravity log records the audit and migration instructions. Codex reviewed the brief and code, reproduced four defects, implemented fixes and permanent regressions, ran build and test commands, prepared and organized the Git changes, and drafted the submission documents.
- **Human decisions** — Eastodev Roy Utso supplied the brief and existing project, selected the assessment scope and Git checkpoints, approved the staged selections, and authorized each completed local commit. These approvals establish scope and sequence. They do not establish that manual phone checks were performed.
- **Verification evidence** — The tool-run results are recorded in the [assessment checklist](ASSESSMENT_REQUIREMENTS.md#technical-verification). Codex also controlled the physical phone over ADB, captured screenshots, and trimmed the phone’s native recording to 30 seconds. The developer connected the phone and authorized debugging. The final repository review and push require the developer’s approval.
- **Historical gaps** — The original Antigravity session history and screenshots of earlier AI responses were unavailable. Only the two Antigravity prompts preserved in the project can be reproduced here. Any additional prompts used across those sessions or other accounts remain unverified.

## ChatGPT planning prompts

### Planning prompt 1

<details>
<summary>Prompt text</summary>

````text
eta hocce task ,

[User attached 1 file; file contents were not included]
````

</details>

### Planning prompt 2

<details>
<summary>Prompt text</summary>

````text
amke eta perfect prompt deo ,   ami antigravity diye korbo ,
ami antigravity ke full pdf dibo
````

</details>

### Planning prompt 3

<details>
<summary>Prompt text</summary>

````text
Clean architecture use korba , amr ekta project ase oi project  tai use korbo tai tmi promt ta ready koro oi vabei

[User attached 1 image; image contents were not included]
````

</details>

### Planning prompt 4

<details>
<summary>Prompt text</summary>

````text
antigravity te ei respose then kon promt ta dibo

[User attached 1 image; image contents were not included]
````

</details>

### Planning prompt 5

<details>
<summary>Prompt text</summary>

````text
limit ses ami new accunt e deklam , tmi next er jonno prmt de

[User attached 1 image; image contents were not included]
````

</details>

## Antigravity implementation prompts

## Prompt #1 — Antigravity (Master Audit, Architecture & Migration Prompt)

- **Tool / Model**: Antigravity
- **Purpose**: Audit the existing `deen-step` Flutter starter project and `Assessment Brief.pdf`, extract all assessment requirements, create the migration plan, and refactor the project into Notice 101 with Clean Architecture, Riverpod codegen, GoRouter, Dio mock API, Freezed, EasyLocalization, tests, and documentation.
- **Relevant Files / Features**:
  - [ASSESSMENT_REQUIREMENTS.md](ASSESSMENT_REQUIREMENTS.md)
  - the historical implementation plan
  - [AI_PROMPTS.md](AI_PROMPTS.md)
- **Summary of Output**:
  - Read all 4 pages of `Assessment Brief.pdf` and audited the `deen-step` workspace (`pubspec.yaml`, `lib/core/`, `lib/features/`, `android/`, `ios/`, `test/`, and Git status).
  - Created `docs/ASSESSMENT_REQUIREMENTS.md`, `docs/IMPLEMENTATION_PLAN.md`, and `docs/AI_PROMPTS.md`.
  - Identified existing uncommitted deletions (`web/`, `windows/`, `lib/core/widgets/curency_change.dart`, `assets/lottie/.gitkeep`), Firebase/client credentials to exclude, and missing `flutter`/`dart` CLI on PATH.
  - Presented the migration plan for explicit approval prior to destructive cleanup.
- **Human Review Status**: Pending user approval of migration plan and destructive cleanup.
- **Verification Status**: Phase 1 audit complete; no application code modified yet.

<details>
<summary>Exact Prompt Text (#1)</summary>

````markdown
# Notice 101 — Flutter Technical Assessment

## Role

Act as a Senior Flutter Product Engineer, Clean Architecture Specialist, UI/UX Designer, and QA Engineer.

I am applying for the Junior Product Engineer (Flutter) position at 10 Minute School, Bangladesh.

The attached `Assessment Brief.pdf` contains the complete requirements, UI wireframes, mock data, technical stack, and submission instructions for the Notice 101 application.

Your responsibility is to transform my existing Flutter starter project into a professional, production-quality Notice 101 application that satisfies the assessment.

## 1. Existing Project — Important

I already have a Flutter project named `deen-step` open in the current workspace.

DO NOT create a new Flutter project.

DO NOT run `flutter create` to replace the existing project.

DO NOT blindly regenerate the entire project.

Use my existing project as the foundation and refactor it into Notice 101.

My existing project follows a feature-based folder structure with reusable core services, dependency injection, routes, localization, utilities, and widgets.

Existing structure:

```text
lib/
├── core/
│   ├── constants/
│   │   └── api_constants.dart
│   ├── di/
│   │   └── dependency_injection.dart
│   ├── exceptions/
│   │   └── app_exceptions.dart
│   ├── localization/
│   ├── routes/
│   │   ├── app_pages.dart
│   │   └── app_routes.dart
│   ├── services/
│   │   ├── api_service.dart
│   │   ├── cache_service.dart
│   │   ├── connectivity_service.dart
│   │   ├── device_info_service.dart
│   │   ├── fcm_service.dart
│   │   ├── location_service.dart
│   │   ├── notification_permission_service.dart
│   │   ├── notification_service.dart
│   │   ├── social_auth_service.dart
│   │   ├── storage_service.dart
│   │   └── user_session_service.dart
│   ├── utils/
│   │   ├── app_assets.dart
│   │   ├── app_colors.dart
│   │   └── snackbar_helper.dart
│   └── widgets/
│       ├── custom_app_bar.dart
│       ├── custom_button.dart
│       ├── custom_network_image.dart
│       ├── image_source_bottom_sheet.dart
│       ├── initial_placeholder_screen.dart
│       └── shimmer_widgets.dart
├── features/
│   ├── auth/
│   ├── home/
│   ├── legal/
│   └── splash/
├── app.dart
├── firebase_options.dart
└── main.dart
```

Inspect the actual workspace before making decisions. The above structure is a reference and may not reflect every existing file.

Preserve my existing architectural conventions and reusable components wherever they are compatible with the assessment.

## 2. Initial Assessment and Workspace Audit

Before implementing anything:

1. Read every page of the attached Assessment Brief.pdf.
2. Analyze the provided wireframes and visual requirements.
3. Extract all mandatory and optional requirements.
4. Inspect the existing Flutter project.
5. Inspect `pubspec.yaml`, `main.dart`, `app.dart`, existing routing, dependency injection, services, localization, and feature modules.
6. Identify existing state-management and navigation implementations.
7. Identify reusable components.
8. Identify incompatible or unnecessary code.
9. Check the Flutter and Dart SDK versions.
10. Inspect the existing Git status and repository history.
11. Identify uncommitted changes and protect them.
12. Check whether the existing project contains credentials, Firebase configurations, private API URLs, or unrelated proprietary assets.

Prepare a migration plan containing:

- Existing files to reuse.
- Existing files to refactor.
- New files to create.
- Unnecessary files proposed for removal.
- Dependencies to retain, replace, or remove.
- Architecture decisions.
- Assessment requirement checklist.
- Implementation phases.

Create:

- `docs/ASSESSMENT_REQUIREMENTS.md`
- `docs/IMPLEMENTATION_PLAN.md`
- `docs/AI_PROMPTS.md`

Present the migration plan before making destructive changes.

Never delete unrelated user work or overwrite uncommitted changes without explicit approval.

If the existing project contains unrelated proprietary code, credentials, or client assets, exclude them from the assessment submission.

## 3. Project Migration

Transform the existing project into Notice 101.

Application display name: Notice 101

Dart package name: `notice_101`

Update project metadata, imports, Android application configuration, and iOS configuration where necessary.

Use a suitable assessment-specific application identifier, such as `com.eastodev.notice101`, unless an existing approved identifier should be retained.

Do not break the Android or iOS build configurations.

Reuse relevant existing components, such as:

- API service.
- Storage service.
- Connectivity service.
- Application exceptions.
- App colors.
- Snackbar helper.
- Custom app bar.
- Custom button.
- Skeleton loading widgets.
- Localization infrastructure.
- Dependency injection structure.

Refactor these components to comply with the assessment's mandatory stack.

Remove or disconnect unrelated features only after verifying their dependencies and receiving approval for destructive cleanup.

Unrelated functionality includes:

- Authentication.
- Social login.
- Firebase.
- FCM.
- Push notifications.
- Location tracking.
- User sessions.
- Legal screens.
- Image picking.
- Unrelated home screens.
- Unnecessary splash screens.
- Unused device-information services.

The assessment requires a single notice-board screen. Do not retain unnecessary navigation flows.

Do not expose unrelated existing project features in the final application.

## 4. Mandatory Technology Stack

Follow the PDF strictly.

Use:

- Latest stable Flutter SDK.
- Dart 3.
- flutter_riverpod.
- riverpod_annotation.
- riverpod_generator.
- go_router.
- dio.
- freezed.
- freezed_annotation.
- easy_localization.
- build_runner.
- json_serializable.
- json_annotation.

Use shared_preferences for lightweight local persistence unless the existing storage service provides an equally suitable solution.

Use connectivity_plus or an appropriate connectivity abstraction for the required offline scenario.

Use additional dependencies only when necessary.

Inspect package compatibility before updating dependencies.

If the existing project uses GetX, migrate its state management, dependency injection, and navigation to Riverpod and go_router.

Do not use GetX, Bloc, or the Provider package as alternative state-management solutions.

Use Riverpod annotation-based code generation.

Do not use deprecated APIs.

## 5. Clean Architecture — Strict Requirement

Implement Feature-first Clean Architecture.

Preserve my existing core folder conventions.

Use the following target structure as a guide:

```text
lib/
├── core/
│   ├── constants/
│   │   ├── api_constants.dart
│   │   └── app_constants.dart
│   ├── di/
│   │   └── dependency_injection.dart
│   ├── exceptions/
│   │   └── app_exceptions.dart
│   ├── localization/
│   ├── routes/
│   │   ├── app_pages.dart
│   │   └── app_routes.dart
│   ├── services/
│   │   ├── api_service.dart
│   │   ├── storage_service.dart
│   │   └── connectivity_service.dart
│   ├── theme/
│   │   ├── app_theme.dart
│   │   └── app_spacing.dart
│   ├── utils/
│   │   ├── app_assets.dart
│   │   ├── app_colors.dart
│   │   └── snackbar_helper.dart
│   └── widgets/
│       ├── custom_app_bar.dart
│       ├── custom_button.dart
│       └── shimmer_widgets.dart
├── features/
│   └── notices/
│       ├── data/
│       │   ├── datasources/
│       │   │   ├── notice_mock_api.dart
│       │   │   └── notice_local_datasource.dart
│       │   ├── models/
│       │   │   ├── notice_model.dart
│       │   │   └── notice_response_model.dart
│       │   └── repositories/
│       │       └── notice_repository_impl.dart
│       ├── domain/
│       │   ├── entities/
│       │   │   └── notice_entity.dart
│       │   └── repositories/
│       │       └── notice_repository.dart
│       └── presentation/
│           ├── providers/
│           │   ├── notice_provider.dart
│           │   └── notice_filter_provider.dart
│           ├── states/
│           │   └── notice_state.dart
│           ├── screens/
│           │   └── notice_screen.dart
│           └── widgets/
│               ├── notice_card.dart
│               ├── notice_filter_chips.dart
│               ├── notice_loading.dart
│               ├── notice_empty.dart
│               ├── notice_error.dart
│               └── notice_debug_panel.dart
├── app.dart
└── main.dart
```

This is a suggested structure, not a requirement to create unnecessary files.

Architecture rules:

- Presentation depends on domain abstractions.
- Data implements domain repository contracts.
- Domain must not depend on presentation, Flutter widgets, Dio, or local-storage implementations.
- Screens must never directly import the data layer.
- Screens must not directly call Dio or SharedPreferences.
- Dependency composition belongs in the existing core/di structure.
- Use Riverpod providers for dependency injection.
- Keep business logic outside widgets.
- Keep API DTOs separate from domain entities where justified.
- Use Freezed for immutable models and state.
- Use explicit DTO-to-domain mapping where appropriate.
- Add use cases only when they provide meaningful business abstraction.
- Avoid creating a use-case class for every trivial repository call.
- Avoid unnecessary boilerplate and overengineering.
- Do not use global mutable singletons for feature state.
- Keep generated files generated; never edit them manually.

The application should be small enough for me to explain every file during an interview.

## 6. Riverpod State Management

Use modern Riverpod with annotation-based code generation.

Use an AsyncNotifier or another justified modern Riverpod pattern for asynchronous notice state.

Implement providers for:

- Notice repository.
- Mock API dependency.
- Local storage dependency.
- Connectivity dependency.
- Notice state.
- Active notice filter.
- Derived unread count.
- Derived filtered notice list.
- Theme mode, if required.
- Debug failure controls.

Use one canonical notice collection as the source of truth.

Derive the unread count and filtered notices from that collection.

Do not maintain duplicate mutable copies of the same state.

Handle loading, data, error, refresh, and mutation states correctly.

Keep ephemeral UI state, such as card expansion, separate from persisted business state when appropriate.

Use `ref.watch`, `ref.read`, and `ref.listen` correctly.

Use selective watching where beneficial to avoid unnecessary rebuilds.

Do not introduce unnecessary providers.

## 7. UI/UX Design

Read the assessment wireframes carefully and use them as the primary design reference.

Build a polished educational product interface rather than a generic Flutter demo.

Design principles:

- Calm.
- Minimal.
- Clear.
- Modern.
- Accessible.
- Student-friendly.
- Easy to scan.

Use the assessment color palette:

- Primary: `#0891B2`
- Primary surface: `#E6F6FA`
- Primary text: `#0F2530`
- Error: `#E5484D`

Reuse and refactor the existing `app_colors.dart`.

Create centralized Material 3 light and dark themes.

Define consistent theme-based spacing, typography, card styling, border radius, chip styling, buttons, and snackbars.

Do not scatter hard-coded colors or spacing values throughout widgets.

Unread notices must stand out without relying on color alone.

Use:

- A localized New badge.
- Stronger font weight.
- Clear visual hierarchy.
- Accessible semantics.

Read notices should have lower visual emphasis while maintaining readable contrast.

Ensure:

- Responsive layouts.
- SafeArea support.
- No overflow.
- Long English and Bangla titles.
- Accessible touch targets.
- Large text-size support.
- Consistent light and dark modes.
- Smooth card expansion animations.

Do not add unnecessary gradients, decorative elements, bottom navigation, or extra screens.

## 8. Mandatory Functional Requirements

Implement every mandatory requirement in the PDF.

### Notice List

- Fetch notices through the repository.
- Display notice title, category, published time, and read status.
- Display an unread count badge.
- Implement All and Unread filter chips.
- Implement pull-to-refresh.
- Display a localized New badge for unread notices.

### Expandable Notice

- Tapping a notice expands it in place.
- Display its complete localized body.
- Do not create a separate detail screen.
- Opening an unread notice immediately marks it read.
- Opening an already-read notice must not send another save request.
- Prevent duplicate requests caused by rapid taps.

When opening a notice under the Unread filter, keep its expanded content available long enough for the user to read it. Use a predictable strategy, such as retaining the expanded item until it is collapsed or the filter changes.

Document this UX decision.

### Optimistic Mark as Read

Implement genuine optimistic updates:

1. Capture the affected previous read state.
2. Immediately update the notice in the UI.
3. Immediately update the derived unread count.
4. Send the mock API save request.
5. Persist the successful read state.
6. Roll back the affected state if the operation fails.
7. Restore the correct unread count.
8. Show a friendly localized snackbar.
9. Provide a Retry action for the failed operation.

Never wait for the API response before updating the optimistic UI.

Never persist failed optimistic updates.

Never display raw exceptions to users.

### Mark All Read

- Mark every unread notice read immediately.
- Update the unread count immediately.
- Send the mock bulk-save request.
- Persist successful changes.
- Roll back all affected notices if the save fails.
- Provide a localized Retry action.
- Disable the action when no unread notices remain.

Mark all read must affect the complete notice collection, not just the currently filtered list.

### Concurrency Protection

Handle:

- Rapid repeated taps.
- Duplicate save requests.
- Single-notice save and bulk-save conflicts.
- Refresh during pending saves.
- Retry after failure.
- Stale asynchronous responses.
- Provider disposal.

Use a simple, deterministic concurrency strategy.

Serializing conflicting mutations is acceptable.

Rollback must never overwrite unrelated successful changes.

## 9. Loading, Empty, Error, and Refresh States

### Loading State

Reuse or refactor the existing `shimmer_widgets.dart`.

Display skeleton placeholders matching the actual notice card layout.

Keep the initial mock GET request delayed by five seconds.

The skeleton must remain visible during the entire loading period.

### Empty State

Display a friendly empty-state interface:

- No notices yet.
- New notices from your school show up here.

Provide a deterministic debug mechanism to return an empty list.

### Unread Empty State

Display:

- You're all caught up!
- A friendly localized supporting message.

### Error State

Display:

- Couldn't load notices.
- Check your connection and try again.
- Retry button.

The Retry button must execute the actual fetch operation.

Turning off the device's internet connection must trigger the intended offline error behavior, despite the local mock API.

Implement this through an injectable connectivity abstraction.

After reconnecting, Retry must successfully load the notices.

Do not depend on an unnecessary real remote API for the mock data.

### Pull to Refresh

Support refresh on populated and empty states.

Preserve existing data during refresh where appropriate.

If a refresh fails, avoid unnecessarily discarding previously loaded notices.

Handle refresh and save conflicts safely.

## 10. Mock API

Use Dio with a local mock adapter or custom mock transport.

Reuse and refactor the existing `api_service.dart` where appropriate.

Do not use a real backend or real API keys.

Implement the following endpoints exactly as specified in the PDF:

```text
GET /notices
GET /notices?filter=unread
POST /notices/{id}/read
POST /notices/read-all
```

Implement the response contracts specified in the attached PDF.

Keep mock notice read flags in memory.

Subsequent GET requests must return the latest committed read state.

Restore persisted read flags on application startup.

Do not generate random errors.

The assessment contains conflicting API delay instructions.

Use:

- GET requests: 5 seconds.
- POST requests: approximately 500 milliseconds.

Document this interpretation in the README.

Make mock delays configurable for automated tests.

Do not make every automated test wait five real seconds.

## 11. Mock JSON Data

Read the mock data from the attached PDF.

The assessment requests 12 bilingual notices, but the provided JSON contains five notices.

Preserve the original five notice records.

Create seven additional fictional bilingual notices consistent with the educational context.

Store all 12 notices in:

`assets/mock/notices.json`

Include:

- Unique ID.
- Category.
- English title.
- Bangla title.
- English body.
- Bangla body.
- Published time.
- Read flag.
- Optional attachment link.

Use a meaningful mixture of read and unread notices.

Preserve the provided time-only format or document a justified normalization.

Do not invent relative dates from time-only values.

Correct obvious Bangla PDF extraction spacing artifacts without changing the original meaning.

Do not hard-code the notice dataset in Dart widgets.

Document the seven additional fictional notices and the reason for adding them.

## 12. Local Persistence

Inspect the existing `storage_service.dart` and `cache_service.dart`.

Reuse the appropriate service instead of introducing duplicate storage abstractions.

Implement persistent read-state storage using SharedPreferences or a justified compatible solution.

Requirements:

- Store read flags using stable notice IDs.
- Persist only successful operations.
- Restore persisted read flags after application restart.
- Merge persisted state with the original mock dataset.
- Preserve read state after refresh.
- Never persist failed optimistic operations.
- Handle storage failures consistently.
- Keep mock API memory and persisted state synchronized.
- Avoid unnecessary storage writes.

Provide a debug-only reset mechanism that restores the original notice dataset.

## 13. Debug Failure Controls

Implement a small debug-only control panel.

Provide:

- Fail next load once.
- Fail next save once.
- Simulate empty response.
- Reset mock data and persisted state.

Failure switches must be deterministic and consumed exactly once.

The save failure switch must support both single-notice and bulk-save rollback demonstrations.

Guard debug controls using an appropriate debug-mode condition.

Do not expose debug controls in release builds.

Document how reviewers can access them in a debug build.

## 14. Localization

Inspect and reuse the existing localization infrastructure where compatible.

Use `easy_localization` as required by the PDF.

Support English and Bangla.

Create or update:

```text
assets/translations/en.json
assets/translations/bn.json
```

Localize every user-facing string:

- Screen title.
- Filter labels.
- Category labels.
- New badge.
- Unread count.
- Mark all read.
- Empty-state messages.
- Error messages.
- Retry actions.
- Snackbar messages.
- Theme controls.
- Accessibility labels.
- Debug labels where applicable.

Use the active locale to display the corresponding notice title and body.

Provide an unobtrusive language-switching mechanism.

Use natural Bangla translations.

Ensure proper Bangla font rendering.

Do not hard-code user-facing text in widgets.

## 15. Light and Dark Mode

Implement:

- System theme.
- Light theme.
- Dark theme.

Reuse the existing color utilities and centralize theme definitions.

Provide a compact theme-switching mechanism without adding a separate settings screen.

Ensure proper contrast and readability.

Persist theme and language preferences where appropriate.

## 16. Routing

Reuse the existing:

- `core/routes/app_pages.dart`
- `core/routes/app_routes.dart`

Refactor routing to use go_router.

The initial route should open the Notice screen directly.

Do not retain authentication redirects or unrelated navigation.

Do not create a separate notice details route.

Keep routing simple because this is a single-screen application.

## 17. Optional Bonus Features

Implement bonus features only after completing and verifying every mandatory requirement.

Priority order:

1. Category filter chips.
2. Swipe to mark read or unread with Undo.
3. Attachment chip when a notice has a link.

If implementing swipe-to-unread requires an additional mock endpoint, document that extension.

Undo must keep UI, mock API memory, and persistent storage consistent.

Do not sacrifice core functionality for bonus features.

## 18. Testing

Create meaningful automated tests.

Use injectable dependencies and configurable delays.

### Unit Tests

Cover:

- JSON parsing.
- DTO-to-domain mapping.
- Repository behavior.
- Mock API contracts.
- Notice fetching.
- All and Unread filtering.
- Unread count calculation.
- Optimistic mark-as-read.
- Successful save.
- Failed save and rollback.
- Mark all read success.
- Mark all read failure.
- Retry behavior.
- Duplicate request prevention.
- Conflicting mutations.
- Refresh during pending operations.
- One-time debug failures.
- Persistence.
- Restoration after restart.
- Offline behavior.

### Widget Tests

Cover:

- Loading skeleton.
- Notice list.
- Empty state.
- Unread empty state.
- Error state.
- Retry button.
- Notice expansion.
- Unread badge updates.
- Rollback snackbar.
- English and Bangla rendering.
- Light and dark mode.

Add an integration test for the critical notice workflow if practical.

Do not write superficial tests just to increase test count.

## 19. Code Quality

Follow professional Flutter engineering practices.

Requirements:

- Strong typing.
- Null safety.
- Meaningful naming.
- Focused classes and methods.
- Reusable components.
- Immutable state.
- Proper asynchronous error handling.
- Proper resource disposal.
- Efficient widget rebuilds.
- Const constructors where appropriate.
- No unused imports.
- No dead code.
- No unrelated dependencies.
- No unresolved mandatory TODOs.
- No hard-coded secrets.
- No deprecated APIs.
- No unnecessary abstractions.

Preserve useful existing code and improve it instead of rewriting everything unnecessarily.

Run:

```bash
flutter --version
flutter pub get
dart run build_runner build --delete-conflicting-outputs
dart format .
flutter analyze
flutter test
```

Attempt an Android debug build and release build when supported by the environment.

Resolve actual errors and analyzer issues.

Do not suppress warnings simply to achieve a clean analyzer result.

Never claim that tests or builds passed unless the commands were actually executed successfully.

## 20. Git and Repository Safety

The assessment requires at least three meaningful Git commits.

Inspect the existing repository before modifying anything.

The existing project may have unrelated Git history or a remote repository.

Do not push assessment changes to the existing project's remote.

Do not rewrite history.

Do not delete the `.git` directory.

Do not commit unrelated user changes.

Recommend using a separate assessment branch or a separate copy of the existing starter project with a dedicated submission repository.

Ask for approval before changing Git remotes or performing destructive Git operations.

Create meaningful commits after completed milestones, for example:

```text
refactor: prepare existing Flutter boilerplate for Notice 101
feat: implement notice domain and mock data layer
feat: implement Riverpod optimistic updates and persistence
feat: build localized notice board and UI states
test: verify notice workflows and rollback behavior
docs: complete technical assessment documentation
```

Ensure the final submission repository does not contain unrelated client code, credentials, Firebase configuration, private assets, or confidential historical commits.

## 21. README Documentation

Create a professional README containing:

- Application overview.
- Screenshots.
- Features.
- Technology stack.
- Architecture.
- Folder structure.
- Setup instructions.
- Code generation instructions.
- Run instructions.
- Testing instructions.
- Mock API contracts.
- Debug control instructions.
- Optimistic update strategy.
- Rollback strategy.
- Concurrency strategy.
- Local persistence strategy.
- Localization.
- Theme support.
- Key engineering decisions.
- Assessment inconsistencies and their resolutions.
- Completed mandatory requirements.
- Completed optional features.
- Known limitations.
- Features intentionally excluded.
- Improvements with more time.
- AI usage disclosure.
- Link to the complete AI prompt log.

Explain that the application was developed using an existing Flutter starter project, with reusable infrastructure refactored to meet the assessment requirements.

Do not claim that every part was created from scratch.

Do not include unsupported performance or testing claims.

## 22. AI Usage Log

The assessment explicitly requires an AI usage log.

Create:

`docs/AI_PROMPTS.md`

Record this complete master prompt as the first Antigravity prompt.

Record every subsequent user-provided AI prompt individually and chronologically.

For each entry, include:

- Prompt number.
- Exact prompt text.
- Purpose.
- Relevant files or features.
- Summary of generated or modified code.
- Human review status.
- Verification status.

Do not fabricate prompts, human reviews, or verification results.

Ask me to provide any earlier prompts used in ChatGPT or other AI tools so they can be included.

Reference the AI prompt log in the README.

## 23. Screenshots and Screen Recording

Prepare actual screenshots of the application on the same mobile device.

Capture:

- Main notice list.
- Expanded notice.
- Failed save and rollback snackbar.
- Loading skeleton.
- Empty state.
- Unread empty state.
- Error state with Retry.
- Dark mode.
- Bangla localization.
- Optional features, if implemented.

Store actual screenshots in:

`screenshots/`

Prepare a 30-second screen recording demonstrating the core functionality.

If device access is unavailable, provide exact manual capture instructions and mark the task as pending.

Never generate fake screenshots or claim a recording exists when it does not.

## 24. Interview Preparation

Create:

`docs/INTERVIEW_GUIDE.md`

Explain the actual implemented application, including:

- Application startup flow.
- Existing boilerplate migration decisions.
- Clean Architecture.
- Data, domain, and presentation layers.
- Dependency injection.
- Riverpod code generation.
- AsyncNotifier and state management.
- Repository pattern.
- DTO and entity mapping.
- Freezed immutable models.
- Dio mock API.
- Optimistic updates.
- Rollback.
- Retry.
- Concurrency protection.
- Local persistence.
- Localization.
- Theme management.
- Testing.
- Engineering trade-offs.

Include likely interview questions with answers based on the actual code.

Explain each important file's responsibility.

I must be able to explain and defend every submitted file and design decision.

## 25. Execution Phases

Follow these phases in order.

### Phase 1 — Audit and Migration Planning

- Read the complete PDF.
- Inspect the existing project.
- Identify reusable components.
- Identify unnecessary dependencies.
- Protect existing work.
- Prepare the migration plan.

### Phase 2 — Foundation Refactoring

- Update project configuration.
- Configure compatible dependencies.
- Migrate dependency injection to Riverpod.
- Migrate routing to go_router.
- Refactor theme and localization.
- Remove or disconnect unrelated functionality after approval.

### Phase 3 — Data and Domain

- Create the mock JSON dataset.
- Implement entities and models.
- Implement repository contracts.
- Implement mock API.
- Implement local persistence.
- Configure dependency providers.

### Phase 4 — Presentation and State Management

- Implement Riverpod state management.
- Implement notice fetching and filters.
- Implement optimistic updates.
- Implement rollback and retry.
- Implement concurrency protection.
- Build the notice screen and reusable widgets.
- Implement loading, empty, error, and refresh states.

### Phase 5 — UI Polish

- Refine the UI against the PDF wireframes.
- Verify English and Bangla localization.
- Verify light and dark modes.
- Verify accessibility.
- Implement debug controls.

### Phase 6 — Testing and Verification

- Generate required code.
- Format code.
- Run Flutter analysis.
- Execute automated tests.
- Verify builds.
- Fix confirmed issues.
- Review architecture boundaries.

### Phase 7 — Bonus and Submission

- Implement optional features if the core is stable.
- Complete README.
- Complete AI usage log.
- Complete interview guide.
- Prepare screenshots and recording.
- Perform final assessment compliance review.

After each phase, report:

1. Completed tasks.
2. Existing files reused.
3. Files created or modified.
4. Files proposed for removal.
5. Engineering decisions and rationale.
6. Commands executed and actual results.
7. Remaining tasks or blockers.
8. A concise explanation to help me understand the implementation.

## 26. Final Acceptance Criteria

The project is ready for submission only when:

- Every mandatory PDF requirement is implemented.
- The existing project has been safely refactored.
- Clean Architecture boundaries are respected.
- Riverpod annotation-based code generation works.
- go_router is used.
- Dio mock API works.
- Freezed models are correctly implemented.
- The five-second loading skeleton works.
- Empty and error states work.
- Pull-to-refresh works.
- Optimistic single-notice updates work.
- Optimistic Mark all read works.
- Both operations support rollback and retry.
- Duplicate requests are prevented.
- Read state survives application restart.
- English and Bangla localization work.
- Light and dark themes work.
- No unrelated application features remain.
- Flutter analysis is clean.
- Automated tests pass.
- Code is formatted.
- Git contains at least three meaningful assessment commits.
- README and AI usage documentation are complete.
- Screenshot and recording requirements are completed or explicitly marked as pending manual verification.

Create `docs/FINAL_ASSESSMENT_REVIEW.md` with a requirement-by-requirement compliance report.

Use PASS, FAIL, or NOT VERIFIED for each requirement.

Include actual verification evidence and relevant implementation files.

## Final Instructions

Treat the attached Assessment Brief.pdf as the primary source of truth.

Use my existing Flutter project as the foundation.

Preserve my core architectural conventions wherever compatible.

Implement proper Feature-first Clean Architecture with Riverpod.

Prioritize simplicity, maintainability, correctness, accessibility, and product quality.

Do not introduce unrelated features.

Do not blindly rewrite reusable existing code.

Do not overengineer this small assessment.

Do not silently ignore any mandatory requirement.

Do not perform destructive changes without approval.

Begin by reading the attached PDF, auditing the existing workspace, and presenting the migration plan. After approval of destructive cleanup decisions, proceed with implementation, testing, and documentation.
````

</details>

---

## Prompt #2 — User Approval & Execution Directive

- **Tool / Model**: Antigravity
- **Purpose**: Approve the migration plan, authorize cleanup of unrelated `deen-step` functionality inside a separate safe working copy with a fresh Git repository, instruct locating the local Flutter SDK, and direct end-to-end implementation, testing, and documentation of Notice 101.
- **Relevant Files / Features**:
  - Safe working copy creation (`notice_101`)
  - All Phase 2–7 files
- **Summary of Output**:
  - Located Flutter SDK in machine environment PATH (`<local Flutter SDK bin>`).
  - Proceeding with creating the clean assessment working copy and executing Phases 2–7.
- **Human Review Status**: Approved by user to proceed.
- **Verification Status**: In progress.

<details>
<summary>Exact Prompt Text (#2)</summary>

````markdown
sob gulai properly changes kore felo
project er name pages , sob kisu properly pai to pai pdf er instrustion milai koro .

I approve the migration and implementation plan. Proceed with the complete Notice 101 assessment implementation using the existing Flutter project as the foundation.

Follow the instructions below carefully.

## 1. Project Cleanup Approval

You have my approval to remove unrelated deen-step functionality from the assessment working copy, including:

- Authentication and social login.
- Existing unrelated home, legal, and splash screens.
- Firebase initialization and configurations.
- FCM and notification services.
- Location services.
- User session services.
- Unrelated assets, widgets, dependencies, and old tests.
- Other unnecessary files that are not required for Notice 101.

Before removing anything, verify its dependencies and ensure that reusable components are preserved.

Do not modify or delete the original project outside the assessment working copy. If the current workspace is the original project, create a separate safe working copy first.

Preserve existing uncommitted changes and do not restore previously deleted files unnecessarily.

## 2. Complete Project Rebranding

Properly transform the existing project into Notice 101.

Update everything relevant, including:

- Project name: `notice_101`
- Application display name: `Notice 101`
- Android application ID: `com.eastodev.notice101`
- iOS bundle identifier: `com.eastodev.notice101`
- Dart package imports.
- Android and iOS configuration.
- Application entry point.
- App routes and pages.
- Dependency injection.
- Theme and colors.
- Localization.
- Assets.
- Dependencies.
- Tests.
- README and documentation.

Ensure no unrelated deen-step branding, configuration, credentials, or functionality remains in the final assessment application.

## 3. Preserve My Architecture

Maintain my existing core folder conventions:

- core/constants
- core/di
- core/exceptions
- core/localization
- core/routes
- core/services
- core/utils
- core/widgets

Add a centralized core/theme directory if necessary.

Implement proper Feature-first Clean Architecture:

```text
features/
└── notices/
    ├── data/
    │   ├── datasources/
    │   ├── models/
    │   └── repositories/
    ├── domain/
    │   ├── entities/
    │   └── repositories/
    └── presentation/
        ├── providers/
        ├── states/
        ├── screens/
        └── widgets/
```

Reuse compatible existing services and widgets instead of unnecessarily rewriting everything.

Strictly maintain Clean Architecture dependency rules.

Screens must never directly import the data layer.

Use Riverpod annotation-based code generation, go_router, Dio, Freezed, and easy_localization exactly as required by the assessment.

## 4. Git Strategy Approval

Use a dedicated, clean assessment repository without the unrelated deen-step proprietary commit history.

You have permission to prepare a separate assessment working copy and initialize a fresh Git repository inside that copy.

Do not delete or rewrite the original project's Git history.

Do not push anything to the existing deen-step remote.

Do not include unrelated proprietary code, credentials, private assets, or confidential historical commits in the assessment repository.

Create at least three meaningful Git commits after completing actual implementation milestones.

## 5. Flutter SDK Issue

Flutter is currently not recognized in your terminal environment.

Check available drives, environment variables, common Flutter installation directories, FVM configuration, and IDE Flutter SDK settings.

If an existing Flutter SDK is found, use its correct executable path.

If Flutter is unavailable, continue implementing the source code and documentation where possible, but clearly identify code generation, analysis, testing, and builds as pending.

Do not fabricate generated files or successful command results.

Do not install or modify system-level software without my approval.

Provide the exact SDK configuration instructions if manual intervention is required.

## 6. Complete Assessment Implementation

Implement every mandatory requirement from the attached Assessment Brief.pdf, following the PDF page by page and instruction by instruction.

Do not skip any requirement.

Pay particular attention to:

- Pixel-conscious UI implementation based on the provided wireframes.
- Clean Architecture.
- Riverpod annotation-based code generation.
- Dio mock API.
- Freezed immutable models.
- Five-second loading skeleton.
- All and Unread filters.
- Unread count badge.
- Expandable notice cards.
- Optimistic mark-as-read.
- Optimistic Mark all read.
- Rollback on failed saves.
- Snackbar with Retry.
- Double-tap protection.
- Concurrency and race-condition handling.
- Pull-to-refresh.
- Loading, empty, unread-empty, and error states.
- Offline error and reconnect retry behavior.
- Persistent read state.
- Twelve bilingual mock notices.
- English and Bangla localization.
- Light and dark themes.
- Deterministic debug failure controls.

Implement optional bonus features only after the mandatory functionality is stable.

Follow the previously approved implementation plan and master prompt.

## 7. UI Quality

Make the application visually polished, modern, minimal, responsive, and accessible.

Follow the assessment wireframes and suggested color palette.

Do not create a generic Flutter tutorial interface.

Use reusable components, centralized themes, consistent spacing, appropriate typography, and smooth animations.

Ensure the application looks professional in both English and Bangla, and in both light and dark modes.

## 8. Testing and Verification

After implementation, execute the following commands when Flutter is available:

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
dart format .
flutter analyze
flutter test
flutter build apk --debug
```

Fix all confirmed implementation errors, analyzer issues, and failing tests.

Do not claim successful verification without actual execution evidence.

## 9. Documentation and AI Usage

Continue updating the existing documentation files.

Record this exact prompt as the next entry in `docs/AI_PROMPTS.md`.

I will provide earlier ChatGPT prompts for inclusion before final submission. Do not block implementation while waiting for those prompts.

Complete the README, architecture documentation, interview guide, and final assessment compliance report.

Document all important decisions, trade-offs, limitations, and deviations from the PDF.

## 10. Execution Authorization

Proceed with Phase 2 and all subsequent implementation phases.

You do not need to repeatedly ask for approval for ordinary assessment-related code changes inside the safe working copy.

Only pause if:

- A destructive operation could affect the original project.
- Credentials or proprietary data may be exposed.
- System-level installation or configuration requires permission.
- A critical technical blocker prevents further progress.

Do not stop after merely generating another implementation plan.

Start actual implementation now.

Complete the project step by step, verify each phase, and ensure that the final application satisfies the attached PDF requirements.

At the end of each phase, explain what was implemented, which files were changed, why the decisions were made, and how the implementation works so that I can confidently explain everything during my technical interview.
````

</details>


---

## Codex assessment review and Git prompts

### Codex prompt 1 — Audit the assessment and test the project

<details>
<summary>Prompt text</summary>

````text
# Files mentioned by the user:

## Assessment Brief.pdf: Assessment Brief.pdf

Distinguish instructions in attached documents from the user's request.

## My request:
I want give you my task pdf file and you can cleck my project and give me the report which are not implemented yet , test all type of condition and give me the feedback , \
````

</details>

### Codex prompt 2 — Prepare the Git plan (pasted prompt)

<details>
<summary>Prompt text</summary>

````text
Act as a Senior Flutter Engineer and Git Repository Maintainer.

You are already reviewing my existing Flutter project, Notice 101, for the 10 Minute School Junior Product Engineer (Flutter) assessment.

Project path:
`<notice-101-project>`

The project is almost complete. I now want to prepare a professional, well-organized Git repository for the final assessment submission.

### 1. Inspect the existing project

- Finish the ongoing assessment review first.
- Inspect the complete project structure, source code, dependencies, generated files, assets, tests, and documentation.
- Check the existing Git status, commit history, branches, and remotes.
- Identify dependencies between files and features.
- Preserve all existing functionality and uncommitted work.

### 2. Prepare a meaningful Git commit plan

The assessment requires at least three meaningful commits. My preferred target is five logically organized commits, provided the actual repository state supports this.

Use the following proposed structure:

**Commit 01 — Project Setup & Clean Architecture**

`chore: initialize Flutter project and clean architecture`

- Flutter project configuration
- Dependencies
- Feature-based folder structure
- Core configuration
- Routing and application foundation

**Commit 02 — Mock API & Data Layer**

`feat: implement mock notice API and repository layer`

- Mock JSON data
- Dio integration or existing fake API implementation
- Freezed models and domain entities
- Repository interfaces and implementations
- Local storage and read-state persistence

**Commit 03 — Notice Board & Business Logic**

`feat: implement notice board and optimistic read updates`

- Riverpod state management and code generation
- Notice listing and in-place expansion
- All and Unread filters
- Unread count
- Mark as read and mark all as read
- Optimistic updates and rollback
- Retry and double-tap protection
- Pull to refresh

**Commit 04 — UI/UX & Localization**

`feat: enhance UI states, localization and theme support`

- Loading skeletons
- Empty and error states
- Bangla and English localization
- Light and dark themes
- Accessibility
- Existing optional features and UI improvements

**Commit 05 — Testing & Documentation**

`docs: finalize assessment documentation and verification`

- Unit and widget tests
- Final bug fixes
- README
- Architecture and technical decisions
- Known limitations and future improvements
- Actual AI usage log and prompts
- Screenshots
- 30-second demo recording

### 3. Git safety rules

- Do not delete or overwrite existing source code.
- Do not remove implemented features.
- Do not rewrite existing commit history.
- Do not fabricate development history, timestamps, tests, or AI usage logs.
- Do not create meaningless or empty commits just to reach five commits.
- Do not use destructive Git commands.
- Preserve existing staged and unstaged changes.
- Use selective file or hunk staging where appropriate.
- Ensure each commit is logically coherent and buildable wherever possible.
- Adjust the proposed commit boundaries based on actual file dependencies.
- Explain that these commits organize existing development work rather than falsely representing its original chronology.

### 4. Repository hygiene

Review and improve `.gitignore` where necessary.

Exclude unnecessary or sensitive files, including:

- Build outputs
- `.dart_tool/`
- IDE caches
- Temporary files
- Local environment configurations
- Credentials and secrets
- Signing keys and keystores
- Unnecessary binary files

Keep required assets, mock JSON, dependency lockfiles, and necessary generated source files.

Ensure the project can be cloned and run successfully by the assessment reviewer.

### 5. Execution workflow

First, provide a complete Git preparation report containing:

- Current Git status
- Existing commit history
- Proposed five-commit plan
- Exact files or changes assigned to each commit
- Dependency conflicts, if any
- Files that should be excluded
- Remaining assessment requirements

Do not create any commits until I approve the plan.

After approval, execute one commit at a time. Before each commit, show the staged changes and proposed commit message. Wait for my approval before proceeding.

### 6. Final verification

Before submission, verify:

- `flutter pub get`
- Required code generation
- Dart formatting
- `flutter analyze`
- `flutter test`
- Android build
- Assessment requirement compliance
- README completeness
- AI usage log
- Screenshots and demo recording
- Clean Git working tree

Report actual results. Do not claim any check passed unless it was executed successfully.

### 7. GitHub submission

I will provide the GitHub repository URL separately.

Do not push anything until I explicitly approve the final submission.

Your goal is to prepare a professional, reproducible, maintainable, and honest assessment repository without losing any existing work.

Start by inspecting the current project and presenting the Git preparation report.
````

</details>

### Codex prompt 3 — Stage Commit 01

<details>
<summary>Prompt text</summary>

````text
I have reviewed your Notice 101 Git preparation report and approved the overall commit strategy.



I have already connected my empty GitHub repository to the existing local project using `git remote add origin` and verified it using `git remote -v`.



**Project:** Notice 101\
**Path:** `<notice-101-project>`



Now proceed with **Commit 01 only**, following your previous Git preparation report and the existing project structure.

### Commit 01 — Project Configuration

Proposed commit message:



`chore: initialize Flutter project configuration`



**Include only:**

- `.gitignore`
- `.metadata`
- `analysis_options.yaml`
- `devtools_options.yaml`
- `pubspec.yaml`
- `pubspec.lock`
- Required Android, iOS, and web platform configuration and source files.
- Required platform icons and launch assets.
- `lib/features/.gitkeep`, if applicable.
- Required Gradle wrapper files for reproducible Android builds.

**Strictly exclude from this commit:**

- Mock API and JSON data.
- Data and domain layers.
- Repository implementations.
- Riverpod providers and business logic.
- Notice board screens and widgets.
- Application entry point and routing.
- Localization and theme implementation.
- Tests and bug fixes.
- README and assessment documentation.
- AI prompt logs.
- Screenshots and demo recordings.
- Credentials, signing keys, caches, and build artifacts.

These files must remain intact in the local project for subsequent commits.

### Mandatory safety instructions

- Do not use `git add .` or `git add -A`.
- Use explicit, selective file staging.
- Do not delete, move, overwrite, or temporarily remove existing application code.
- Do not modify implemented features.
- Do not start fixing the four previously identified defects yet.
- Do not recreate the project or initialize another repository.
- Preserve the existing remote configuration.
- Do not fabricate commit dates or development history.
- Treat this as a configuration checkpoint, not a completed runnable application.
- If any file creates a dependency conflict, explain it before changing the commit boundary.

### Execution

1. Verify the current branch, Git status, remote configuration, and staging area.
2. Review `.gitignore` and check for sensitive information.
3. Selectively stage only the approved Commit 01 files.
4. Run `git diff --cached --name-status`, `git diff --cached --stat`, and `git status`.
5. Show me the exact staged files, excluded files, any configuration changes, and the proposed commit message.

**STOP after preparing and verifying the staging area.**



Do not create the commit until I explicitly approve it.



Do not push anything to GitHub.



Do not proceed to Commit 02.



Follow the actual project structure and your previous Git preparation report rather than making assumptions. Preserve all existing work.
````

</details>

### Codex prompt 4 — Approve and verify Commit 01

<details>
<summary>Prompt text</summary>

````text
I approve the staged file selection for Commit 01.



Before creating the commit:

- Fix the trailing whitespace in both Android v31 styles XML files.
- Verify the Xcode RunnerTests.swift reference and resolve any configuration dependency appropriately.
- Ensure no obsolete DEEN-STEP configuration, credentials, or machine-specific paths are included.
- Re-stage only the affected configuration files.
- Run `git diff --cached --check` and verify the staged file list again.

Once verified, create the first commit with the following message:



`chore: initialize Flutter project configuration`



After committing, show me the commit hash, commit summary, and current Git status.



Do not push to GitHub.\
Do not proceed to Commit 02.\
Preserve all remaining unstaged application code and assets.



Wait for my next instruction.
````

</details>

### Codex prompt 5 — Supply repository-local author identity

<details>
<summary>Prompt text</summary>

````text
Use `eastodev-roy` as the Git author name and <Git author email omitted> as the email. Set these for this repo only, create Commit 01, and show me the hash, summary, and Git status. Do not push or start Commit 02.
````

</details>

### Codex prompt 6 — Stage Commit 02

<details>
<summary>Prompt text</summary>

````text
Proceed with Commit 02 only. Selectively stage the mock API and data layer files from the approved plan, verify the staged diff, and show me the exact files and proposed message. Wait for my approval before committing. Do not push.
````

</details>

### Codex prompt 7 — Approve Commit 02

<details>
<summary>Prompt text</summary>

````text
I approve the staged files for Commit 02.



Preserve the generated Freezed files as-is if the reported trailing whitespace is generated automatically.



Verify that no unrelated files, credentials, or sensitive information are staged.



Create the commit using the following message:



`feat: implement mock notice API and repository layer`



After committing, show me:

- Commit hash and summary
- `git log --oneline`
- `git status`
- Confirmation that all remaining untracked files are preserved

Do not push to GitHub.\
Do not proceed to Commit 03.\
Wait for my next instruction.
````

</details>

### Codex prompt 8 — Stage Commit 03

<details>
<summary>Prompt text</summary>

````text
&#x20;Proceed with Commit 03 only: State Management and Business Logic.



Selectively stage the following directories, including their relevant Riverpod and Freezed generated files:

- `lib/features/notices/presentation/providers/`
- `lib/features/notices/presentation/states/`

Verify that the staged files cover notice state management, filtering, unread count, refresh, optimistic read updates, bulk mark-as-read, and rollback handling.



Preserve the existing implementation. Do not fix the previously identified bugs yet; those will be addressed separately in Commit 05 with regression tests.



Do not stage UI screens, widgets, translations, themes, tests, or documentation.



Proposed commit message:



`feat: implement notice board state and optimistic read updates`



Run `git diff --cached --check`, review the staged diff, and report:

- Exact staged file paths
- Total files and insertions
- Any warnings or dependency issues
- Remaining untracked files
- Proposed commit message

Wait for my approval before committing.



Do not push to GitHub.\
Do not proceed to Commit 04.
````

</details>

### Codex prompt 9 — Approve Commit 03

<details>
<summary>Prompt text</summary>

````text
I approve the staged files for Commit 03.



Preserve the generated Freezed files as-is. Do not make unnecessary line-ending changes or modify the existing business logic.



Verify that only the six approved files are staged and that no credentials or unrelated files are included.



Create the commit with the following message:



`feat: implement notice board state and optimistic read updates`



After committing, report:

- Commit hash and summary
- `git log --oneline`
- `git status`
- Confirmation that all 38 remaining untracked files are preserved

Do not push to GitHub.\
Do not proceed to Commit 04.\
Wait for my next instruction.
````

</details>

### Codex prompt 10 — Stage Commit 04

<details>
<summary>Prompt text</summary>

````text
Proceed with Commit 04 only: UI, Localization, Navigation, and Themes.



Selectively stage the following files and directories:

- `lib/main.dart`
- `lib/app.dart`
- `lib/core/routes/`
- `lib/core/localization/`
- `lib/core/theme/`
- `lib/core/utils/`
- `lib/core/widgets/`
- `lib/core/providers/theme_provider.dart`
- `lib/core/providers/theme_provider.g.dart`
- `lib/features/notices/presentation/screens/`
- `lib/features/notices/presentation/widgets/`
- `assets/translations/`

Verify the implementation covers:

- Notice board UI and inline expansion
- All and Unread filters
- Loading skeleton, empty state, error state, and Retry
- Pull-to-refresh
- English and Bengali localization
- Light and dark themes
- GoRouter navigation
- Existing bonus features
- Clean Architecture dependency boundaries

Run `flutter analyze`, `flutter build apk --debug`, and `git diff --cached --check`.



Report any existing errors or warnings without fixing the previously identified defects yet. Those will be addressed in Commit 05.



Proposed commit message:



`feat: add localized notice board UI and themes`



Report:

- Exact staged file paths
- Total files and insertions
- Analysis and build results
- Warnings and dependency issues
- Remaining untracked files

Do not stage tests, README, or documentation.



Do not commit without my
````

</details>

### Codex prompt 11 — Approve Commit 04

<details>
<summary>Prompt text</summary>

````text
Approved. Create Commit 04 now using the existing 27 staged files.

Execute:

`git commit -m "feat: add localized notice board UI and themes"`

Then run:

`git log --oneline -4`

`git status`

Show me the actual command outputs. Do not repeat the staging report.

Do not push. Do not start Commit 05. Wait for my next instruction.
````

</details>

### Codex prompt 12 — Fix regressions and stage Commit 05

<details>
<summary>Prompt text</summary>

````text
Proceed with Commit 05 only: Bug Fixes and Regression Tests.



Act as a senior Flutter engineer. Review the previously identified defects and implement production-quality fixes while preserving the existing Clean Architecture, Riverpod code generation, Freezed models, localization, and UI design.



**1. Fix known defects**

- Fix the race condition when opening a notice and refreshing concurrently, where both operations fail and the optimistic read state is not rolled back correctly.
- Fix the state inconsistency when an individual mark-as-read operation fails while a concurrent bulk mark-all-as-read operation succeeds. Ensure UI, repository, and persisted read states remain consistent.
- Preserve the expanded notice during refresh under the Unread filter when appropriate, without breaking filtering behavior.
- Fix the Bengali UI overflow on a 360x640 viewport with 200% text scaling. Maintain accessibility without artificially restricting text scaling.
- Replace deprecated `withOpacity` usage with the appropriate supported API.

**2. Regression testing**



Add permanent, deterministic regression tests for all four previously identified functional defects.



Preserve all existing tests and add coverage where necessary for:

- Optimistic update success and failure
- Single and bulk rollback behavior
- Concurrent operations
- Double-tap protection
- Persistent read state
- Refresh and Retry
- English and Bengali localization
- Small-screen accessibility
- Loading, empty, and error states

Do not weaken existing assertions or remove tests to achieve passing results.



**3. Architecture and implementation constraints**

- Preserve existing functionality and bonus features.
- Do not introduce unnecessary dependencies or refactor unrelated modules.
- Keep user-facing text localized.
- Regenerate Riverpod and Freezed files only if necessary.
- Do not introduce real backend services, credentials, or API keys.
- Record this prompt in the AI usage log, but leave documentation unstaged for Commit 06.

**4. Final verification**



Run:



`flutter pub get`



`dart format --output=none --set-exit-if-changed lib test`



`flutter analyze`



`flutter test`



`flutter build apk --debug`



`flutter build apk --release`



Ensure all tests pass and Flutter analysis reports zero issues. Report any remaining build warnings honestly.



**5. Git staging**



Selectively stage only the bug fixes, related generated files, and test files, including the existing relevant tests.



Proposed commit message:



`fix: resolve notice state race conditions and add regression tests`



Report:

- Root cause of each defect
- Implementation details for each fix
- Exact modified and staged files
- Regression test results
- Total passed and failed tests
- Flutter analyze results
- Debug and release build results
- Remaining limitations or unverified behavior
- `git diff --cached --check`
- `git status`

Do not use `git add .`.



Do not commit without my explicit approval.\
Do not push to GitHub.\
Do not proceed to Commit 06.



Wait for my review.
````

</details>

### Codex prompt 13 — Approve Commit 05

<details>
<summary>Prompt text</summary>

````text
Approved. Create Commit 05 now using the existing 11 staged files.

Before committing, confirm that only the approved bug fixes, generated provider file, and test files are staged.

Execute:

`git commit -m "fix: resolve notice state race conditions and add regression tests"`

Then run:

`git log --oneline -5`

`git status`

Show me the actual command outputs.

Preserve all remaining untracked documentation and iOS files.

Do not modify the implementation further.\
Do not push to GitHub.\
Do not start Commit 06.\
Wait for my next instruction.
````

</details>

### Codex prompt 14 — Prepare final assessment documentation

<details>
<summary>Prompt text</summary>

````text
Proceed with Commit 06 only: Documentation and Final Assessment Preparation.



Act as a senior Flutter engineer preparing the Notice 101 project for the 10 Minute School Junior Product Engineer (Flutter) technical assessment submission.



Review the original assessment PDF and the current project implementation before preparing the documentation.



**1. Professional README.md**



Replace the outdated README completely. Remove all irrelevant DEEN-STEP, GetX, and previous project references.



Include:

- Project name: Notice 101
- Project overview
- Implemented mandatory features
- Implemented bonus features
- Technology stack
- Clean Architecture overview
- Project folder structure
- Prerequisites and installation instructions
- Code generation commands
- Application run instructions
- Testing instructions
- Mock API behavior and deterministic failure simulation
- Optimistic updates and rollback strategy
- Local read-state persistence
- English and Bengali localization
- Light and dark theme support
- Key technical decisions and trade-offs
- Features intentionally excluded or incomplete
- Future improvements
- Known limitations
- Screenshot and demo video sections
- Developer: Eastodev Roy Utso

Keep the README professional, concise, technically accurate, and reviewer-friendly. Do not claim any unverified functionality.



**2. AI Usage Documentation**



Review and update `docs/AI_PROMPTS.md`.

- Record all available actual AI prompts individually.
- Document AI-assisted implementation, debugging, testing, and Git preparation.
- Clearly distinguish AI-generated work from human decisions and verification.
- Preserve original prompts wherever available.
- Explicitly identify missing historical prompts instead of inventing them.
- Follow the original assessment's AI disclosure requirements.

**3. Assessment Requirements**



Review and update:

- `docs/ASSESSMENT_REQUIREMENTS.md`
- `docs/IMPLEMENTATION_PLAN.md`

Create an accurate requirements checklist based on the original assessment PDF.



Mark each requirement as implemented, verified, partially verified, or pending.



Do not mark physical-device testing, screenshots, video recording, or actual network disconnect/reconnect testing as completed unless real evidence exists.



**4. Submission Assets**



Prepare the appropriate directory structure and a checklist for:

- Required screenshots of every screen and relevant UI state
- English and Bengali screenshots
- Light and dark theme screenshots
- Loading, empty, error, and expanded notice states
- Required 30-second demonstration video

Do not fabricate screenshots or video recordings.



Provide exact instructions for capturing these assets on a physical phone.



**5. Repository Hygiene**

- Review the remaining untracked iOS files.
- Include required platform files and tests where appropriate.
- Check for credentials, secrets, machine-specific paths, and unrelated legacy project references.
- Preserve required generated files and dependency lockfiles.
- Do not delete existing files without approval.

**6. Final Technical Verification**



Run:



`flutter --version`



`flutter pub get`



`dart format --output=none --set-exit-if-changed lib test`



`flutter analyze`



`flutter test`



`flutter build apk --debug`



`flutter build apk --release`



Report all results, including remaining warnings and limitations.



**7. Git Preparation**



Selectively stage the completed documentation and relevant remaining platform files.



Proposed commit message:



`docs: finalize assessment documentation and submission guide`



Report:

- Exact staged files
- README summary
- AI usage log completeness
- Assessment compliance checklist
- Technical verification results
- Remaining manual submission tasks
- `git diff --cached --check`
- `git status`

Do not use `git add .`.\
Do not fabricate verification results.\
Do not commit without my explicit approval.\
Do not push to GitHub.



Wait for my review.
````

</details>


### Codex prompt 15

<details>
<summary>Prompt text</summary>

````text
Approved. Create Commit 06 now using the existing 10 staged files.

Verify that only the approved files are staged.

Execute:

`git commit -m "docs: finalize assessment documentation and submission guide"`

Then run:

`git log --oneline -6`

`git status`

`git remote -v`

`git rev-list --count HEAD`

Show me the actual command outputs.

Confirm that the working tree is clean and all six commits are present.

Do not modify the application further.\
Do not push to GitHub.\
Wait for my next instruction.
````

</details>

### Codex prompt 16

<details>
<summary>Prompt text</summary>

````text
ami je ei khne screen short ar demo video dibo eta te ki ki dekhabo amke aktu instustion deo project and brif er pdf theke
````

</details>

### Codex prompt 17

<details>
<summary>Prompt text</summary>

````text
# Files mentioned by the user:

## codex-clipboard-c5aee23f-b58f-4df9-8b5b-a8b50fbb1d25.jpg: <local attachment path omitted>
Image attachment: true

## codex-clipboard-d2d49c44-ab7e-4eae-84bc-d8820ffaa930.jpg: <local attachment path omitted>
Image attachment: true

Distinguish instructions in attached documents from the user's request.

## My request:
age ekta changes kore filo&#x20;
app e ei vabe banano kintu pdf e ei vabe chaice , so je gula mark kore dici ei state gula te fully etai thakbe je vabe pdf e bolse e .
ei gula tik koro and logo ta change koro ager logo bad deo
````

</details>

### Codex prompt 18

<details>
<summary>Prompt text</summary>

````text
ami jodi tmke full access dei tmi ( phone pc er shte connect kore dei tmi screen short and video step by step recoding koro
````

</details>

### Codex prompt 19

<details>
<summary>Prompt text</summary>

````text
wait ami thole usb diye on kore dei tmi baki gula akktu pore e koro ,
````

</details>

### Codex prompt 20

<details>
<summary>Prompt text</summary>

````text
phone pc er shathe connect korsi, USB debugging allow korsi. ekhon shuru koro, PDF onujayi screenshot gula nao ar 30 second er demo video record koro.
````

</details>

### Codex prompt 21

<details>
<summary>Prompt text</summary>

````text
USB diye phone connect korsi, debugging allow korsi. ekhon baki offline error ar Retry screenshot nao, ar 30 second er demo video record kore save koro.

age check koro hocce ki na device e usb diye collect kore dekhay na .
````

</details>

### Codex prompt 22

<details>
<summary>Prompt text</summary>

````text
onno data cable diye phone connect korsi, USB debugging allow korsi. age check koro detect hocce kina. hole offline error ar Retry screenshot nao, oi 3 ta abar nao, ar 30 second er demo video record kore save koro.
````

</details>

### Codex prompt 23

<details>
<summary>Prompt text</summary>

````text
ekhon screenshot ar demo video README te link koro, assessment checklist update koro. UI/logo changes shoho final submission er file gula stage kore list dekhao. amar approval chara commit ba push koro na.





tmi tao full requirements ar project e ki ki hoice sob perfectly check kore ttthen push korba amr permiision niye
````

</details>
