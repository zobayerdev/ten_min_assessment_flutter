# Notice 101

A calm, scannable single-screen student notice board built with Flutter. Students can browse bilingual notices (English & Bangla), filter by unread status or category, tap to expand notices in place with instant optimistic read updates, and rely on automatic rollback when network saves fail.

---

## Table of Contents

- [Notice 101](#notice-101)
  - [Table of Contents](#table-of-contents)
  - [Features](#features)
  - [Tech Stack \& Architecture](#tech-stack--architecture)
  - [Folder Structure](#folder-structure)
  - [How to Run](#how-to-run)
  - [Testing UI States](#testing-ui-states)
  - [Key Decisions](#key-decisions)
  - [What Was Cut](#what-was-cut)
  - [What I Would Do With More Time](#what-i-would-do-with-more-time)
  - [AI Usage Log](#ai-usage-log)
  - [Screenshots](#screenshots)
    - [Core Notice Flows](#core-notice-flows)
    - [UI States (Loading, Empty \& Error)](#ui-states-loading-empty--error)

---

## Features

- **Single-Screen Notice Board:** View all student notices in a clean, scannable feed without navigating away to a separate detail screen.
- **In-Place Expansion & Instant Read:** Tapping an unread notice expands its full body text in place, immediately clears the `"New"` indicator, and decrements the unread counter.
- **Optimistic Updates & Kindly Rollback:** Individual mark-as-read and `Mark all read` actions update the UI immediately and roll back gracefully with an actionable `RETRY` snackbar if the save fails.
- **Double-Tap Protection:** In-flight request locking (`inFlightIds` & `isMarkingAll`) prevents duplicate API calls during rapid taps.
- **Filter Chips & Unread Badge:** Filter by `All`, `Unread`, or categories (`Exams`, `Classes`, `General`) with a live unread count badge and pull-to-refresh.
- **Swipe Actions & Attachments:** Swipe horizontally on any card to toggle read/unread with an `UNDO` snackbar, and view attachment indicators on notices containing links.
- **Bilingual Localization (EN / BN):** Full English and Bangla support via `easy_localization` with zero hard-coded UI strings.
- **Light & Dark Mode:** Theme-driven colors and spacing derived from the brand palette (`#089182`, `#E6F6FA`, `#0F2530`, `#E5484D`).
- **Offline State Persistence:** Read states persist in both in-memory mock storage and `SharedPreferences` across app restarts.

---

## Tech Stack & Architecture

- **Framework:** Flutter (Latest Stable) & Dart 3
- **State Management:** `flutter_riverpod` with `riverpod_annotation` code generation
- **Data Modeling:** `freezed` & `json_serializable`
- **Navigation:** `go_router`
- **Networking & Mock API:** `dio` with a custom `HttpClientAdapter` (`MockNoticeApi`)
- **Localization:** `easy_localization` (`en` & `bn`)
- **Local Storage:** `shared_preferences`
- **Loading Skeletons:** `shimmer`

---

## Folder Structure

Strict feature-first clean architecture where the `presentation` layer never imports from the `data` layer:

```text
notice_101/
├── assets/
│   ├── mock/
│   │   └── notices.json
│   └── translations/
│       ├── en.json
│       └── bn.json
├── lib/
│   ├── core/
│   │   ├── router/
│   │   │   └── app_router.dart
│   │   ├── storage/
│   │   │   └── local_storage_service.dart
│   │   └── theme/
│   │       └── app_theme.dart
│   ├── features/
│   │   └── notices/
│   │       ├── data/
│   │       │   ├── datasources/
│   │       │   │   └── mock_notice_api.dart
│   │       │   ├── models/
│   │       │   │   └── notice_dto.dart
│   │       │   └── repositories/
│   │       │       └── notice_repository_impl.dart
│   │       ├── domain/
│   │       │   ├── entities/
│   │       │   │   └── notice.dart
│   │       │   └── repositories/
│   │       │       └── notice_repository.dart
│   │       └── presentation/
│   │           ├── providers/
│   │           │   └── notices_provider.dart
│   │           ├── screens/
│   │           │   └── notices_screen.dart
│   │           └── widgets/
│   │               ├── notice_card.dart
│   │               ├── notice_skeleton.dart
│   │               └── state_views.dart
│   └── main.dart
└── pubspec.yaml
```

---

## How to Run

1. **Clone or open the repository:**
   ```bash
   cd notice_101
   ```

2. **Install Flutter packages:**
   ```bash
   flutter pub get
   ```

3. **Run code generation (Freezed, Riverpod, JSON Serializable):**
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```

4. **Launch the app on an emulator or physical device:**
   ```bash
   flutter run
   ```

5. **Verify formatting and static analysis:**
   ```bash
   dart format .
   flutter analyze
   ```

---

## Testing UI States

1. **Loading State (5-Second Skeleton):**
   - `MockNoticeApi` is configured with `simulatedLatency = const Duration(seconds: 5)` so shimmer skeleton placeholders remain visible for 5 seconds on initial load and pull-to-refresh.
2. **Empty State:**
   - Select the **Unread** filter after marking all notices read to view *"You're all caught up"*, or comment out `'notices': items` and uncomment `'notices': []` inside `MockNoticeApi` to verify the *"No notices yet"* empty view.
3. **Error State & Optimistic Rollback:**
   - Turn off device Wi-Fi/mobile data (or select **Fail next API call once** from the top-right overflow menu).
   - Pull to refresh to verify the **Error** screen and **Retry** button after reconnecting.
   - Tap an unread notice while offline to see it optimistically mark as read, then roll back immediately with a dark navy snackbar (`Couldn't mark as read` + `RETRY`).

---

## Key Decisions

1. **Custom `Dio` `HttpClientAdapter` for Mock API:**
   Instead of bypassing `Dio` with a plain fake repository, `MockNoticeApi` implements `HttpClientAdapter`. The repository executes real `GET /notices`, `GET /notices?filter=unread`, `POST /notices/{id}/read`, and `POST /notices/read-all` calls, allowing a drop-in switch to a live backend without touching domain or presentation code.
2. **Non-Color Unread Differentiation:**
   Unread notices are distinguishable without relying on color alone through bold typography (`w700` vs `w600`), higher-contrast icon containers, an explicit `"New"` label, and faded styling on read items.
3. **Optimistic UI with Double-Tap Locks:**
   Tapping an unread notice immediately updates local Riverpod state and locks that ID in `inFlightIds` while the `POST` request runs. Concurrent taps toggle expansion smoothly without firing duplicate network requests, and failed saves roll back only the affected notice.
4. **Dual Read-State Synchronization:**
   Read flags are updated in memory inside `MockNoticeApi` (so subsequent `GET /notices` calls return accurate read states) and persisted in `SharedPreferences` so read progress survives app restarts.

---

## What Was Cut

- **Embedded Attachment Browser:** Notices with `attachment_url` display a localized attachment pill chip inside the expanded card rather than opening an in-app WebView or PDF viewer, keeping the experience focused on a fast single-screen notice board.
- **Keyword Search & Date Range Filtering:** Omitted to preserve the calm, uncluttered wireframe layout and avoid unnecessary controls on a 12-notice feed.
- **Push Notifications:** Excluded since the project uses offline mock JSON data with no external backend or API keys.

---

## What I Would Do With More Time

- **Automated Unit & Widget Tests:** Add Riverpod provider tests for optimistic rollback and double-tap concurrency, plus widget tests covering all six states (Default, Expanded, Rollback, Loading, Empty, and Error).
- **Screen-Reader Live Announcements:** Use `SemanticsService.announce` when notices are marked read or rolled back for improved TalkBack and VoiceOver accessibility.
- **External Link Opening:** Connect the attachment chip to `url_launcher` with safe URL validation and error handling.
- **Pagination Support:** Extend `GET /notices` with cursor-based pagination for larger school notice archives.


---

## AI Usage Log

All prompts used during the development of this project, listed chronologically:

1. **Initial Architecture & App Scaffolding**
   > *"Read the attached Assessment Brief documentation and build the Notice 101 Flutter application following the specified architecture, UI states, and requirements. [Attached: Assessment Brief.pdf]"*
   - **Outcome:** Created the feature-first clean architecture (`data`, `domain`, `presentation`), `pubspec.yaml`, color palette and theme (`#089182`, `#E6F6FA`, `#0F2530`, `#E5484D`), English/Bangla translation files, `LocalStorageService`, `Riverpod` controller with optimistic updates and rollback, and initial UI screens.

2. **Mock API Implementation Clarification**
   > *"How should I handle the Mock API endpoints and responses shown in this specification?"*
   - **Outcome:** Designed the `Dio` `HttpClientAdapter` implementation to handle `GET /notices`, `GET /notices?filter=unread`, `POST /notices/{id}/read`, and `POST /notices/read-all` with in-memory and `SharedPreferences` synchronization.

3. **Troubleshooting Windows Gradle Daemon Lock**
   > *"Why am I getting this Gradle build failure (`Timeout waiting to lock journal cache` in `.gradle\caches\journal-1`), and how can I fix it?"*
   - **Outcome:** Diagnosed stale background Java/Gradle daemon lock contention on Windows and provided `taskkill` and lock cleanup commands.

4. **Resolving Stuck `./gradlew --stop` Command**
   > *"How do I terminate this stuck `./gradlew --stop` process that has been hanging on `> IDLE`?"*
   - **Outcome:** Terminated the hung Gradle daemon via `Ctrl+C` and `taskkill /F /IM java.exe`, removed the stale lock file, and unblocked the build.

5. **Fixing Recurring Gradle Lock Across Drives**
   > *"The `Timeout waiting to lock journal cache` error is recurring when launching the app on my device—how can I resolve this permanently?"*
   - **Outcome:** Added `org.gradle.daemon=false` and `org.gradle.vfs.watch=false` to `android/gradle.properties` to prevent background daemon locks.

6. **Fixing Kotlin Incremental Cache & Problem Report Lock**
   > *"How do I solve these two build failures: `Could not close incremental caches` in `:shared_preferences_android:compileDebugKotlin` and `FileAlreadyExistsException: problems-report.html`?"*
   - **Outcome:** Disabled Kotlin incremental cache locking (`kotlin.incremental=false`, `kotlin.incremental.java=false`) in `android/gradle.properties` and cleaned the `build/` directory.

7. **Aligning Wireframe Layout & Visual Details**
   > *"How does the current UI differ from these required wireframe screens (Notices, Notice opened in place, Save failed rollback, Loading, Empty, and Error)?"*
   - **Outcome:** Audited differences between the initial UI and the assessment wireframes (header placement of `Mark all read`, wrapped filter chip order, plain `"New"` unread indicator, read card fade-out, and dark navy snackbar with amber `RETRY` button).

8. **Pixel-Accurate Wireframe UI Refinement**
   > *"Please update the UI widgets and screens to match the exact visual design and layout shown in the provided wireframe screenshots."*
   - **Outcome:** Refined `notices_screen.dart`, `notice_card.dart`, `notice_skeleton.dart`, and `state_views.dart` to match the visual hierarchy, spacing, colors, and states in the wireframes.

9. **Cleaning & Formatting Starter JSON Data**
   > *"Please clean up the broken Bangla character spacing and properly format this starter notices JSON data. [Pasted raw JSON]"*
   - **Outcome:** Fixed broken Unicode spacing in Bangla strings (`title_bn`, `body_bn`) and formatted valid JSON for `assets/mock/notices.json`.

10. **Verifying Loading, Empty, and Error States**
    > *"How can I ensure all three UI states—Loading (with a 5-second skeleton delay), Empty (by commenting out the mock response), and Error (by turning off the internet connection and using Retry)—work properly for verification?"*
    - **Outcome:** Updated `MockNoticeApi` with a 5-second simulated delay, an easy comment toggle for empty responses, and an `InternetAddress.lookup` connectivity check so turning off device internet triggers the Error state and `Retry` recovery flow.

11. **Generating Project README & AI Usage Log**
    > *"Please write a comprehensive `README.md` covering how to run the project, key architectural decisions, what was cut, what I would do with more time, and a chronological AI usage log of all prompts."*
    - **Outcome:** Structured the project `README.md` with setup instructions, architectural decisions, scope cuts, future improvements, and the chronological AI usage log.

12. **Providing Complete Raw Markdown Code**
    > *"Could you provide the complete `README.md` file inside a single raw Markdown code block so I can copy it directly?"*
    - **Outcome:** Delivered the complete, copy-ready `README.md` inside a properly fenced Markdown code block.


--- 
## Screenshots

### Core Notice Flows
| Notices List | Notice Opened (In Place) | Save Failed (Rollback) |
| :---: | :---: | :---: |
| <img src="https://github.com/user-attachments/assets/3e7855e1-bf91-46ee-a192-ab5e4cf18f6c" width="240" alt="Notices List"/> | <img src="https://github.com/user-attachments/assets/3e7855e1-bf91-46ee-a192-ab5e4cf18f6c" width="240" alt="Notice Opened in Place"/> | <img src="https://github.com/user-attachments/assets/0e9e4af2-38d5-40c1-a5b5-438577d9333a" width="240" alt="Save Failed Rollback"/> |

### UI States (Loading, Empty & Error)
| Loading State | Error State |
| :---: | :---: |
| <img src="https://github.com/user-attachments/assets/349191c4-2127-4855-8bfc-c1dc7d463c88" width="240" alt="Loading State"/> | <img src="https://github.com/user-attachments/assets/4ee31753-441e-41b5-a032-e019d737bb0f" width="240" alt="Error State"/> |

---

https://github.com/user-attachments/assets/6ad34066-334b-4c92-95fc-94271c0532d7