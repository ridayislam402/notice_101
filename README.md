# Notice 101

A calm, clear, and scannable single-screen student notice board built with Flutter, Dart 3, Riverpod codegen, GoRouter, Dio, Freezed, and `easy_localization` (English & Bangla).

## Features

### Core Requirements
- **Single-screen notice board** (`/` via `go_router`) with **in-place card expansion** (`AnimatedSize`) — no separate detail route.
- **5-second Mock Dio API** (`MockNoticeDioAdapter` implementing `HttpClientAdapter`) serving 12 English & Bangla notices from `assets/mock/notices.json`.
  - `GET /notices` and `GET /notices?filter=unread`
  - `POST /notices/{id}/read`, `POST /notices/{id}/unread`, and `POST /notices/read-all`
- **Persistent read state**: Read flags are kept in memory inside the mock adapter and persisted across app restarts via `SharedPreferences`.
- **Optimistic updates with rollback & double-tap protection**:
  - Tapping an unread notice expands it in place and marks it read immediately while decrementing the unread count badge.
  - **Mark all read** updates all notices optimistically.
  - In-flight `savingIds` and `isMarkingAllRead` guards prevent duplicate requests on rapid double taps.
  - Failed saves roll back the item's read status kindly and show a themed snackbar with a **RETRY** action (no raw error messages).
- **All UI States**:
  - **Loading**: Animated skeleton card placeholders visible during the 5-second mock fetch.
  - **Empty**: Friendly `"No notices yet"` empty view, plus `"You're all caught up"` when filtering `Unread` with zero unread items.
  - **Error**: `"Couldn't load notices"` with a **Retry** button and pull-to-refresh support.
- **Non-color-only unread cues**: Bold title weight, `"New"` badge with dot, corner indicator dot on the category icon box, higher card elevation/border contrast, and screen-reader semantics.
- **Localization & Theming**: Full English (`en`) and Bangla (`bn`) UI + notice content via `easy_localization`, plus light and dark themes built from `NoticeColors` and `AppSpacing` `ThemeExtension`s (`#0891B2`, `#E6F6FA`, `#0F2530`, `#E5484D`).

### Bonus Features Implemented
- **Category filter chips**: `All`, `Unread` (with live unread count badge), `Exams`, `Classes`, and `General`.
- **Swipe to mark read / unread with Undo**: Horizontal swipe (`Dismissible` with `confirmDismiss`) toggles read state optimistically and offers an **UNDO** snackbar.
- **Attachment chip**: Notices containing a `link` field display an `"Open attachment"` chip inside the expanded view.

### Deterministic Debug Controls
Tap the tune icon (`⚙️` / sliders) in the top-right app bar to open **Demo & Debug Controls**:
- Switch **Language** (`English` / `বাংলা`) or tap the quick `বাং`/`EN` button in the app bar.
- Switch **Appearance** (`System` / `Light` / `Dark`).
- Toggle one-shot fault switches:
  - **Fail next load once** (triggers the Error state on next pull-to-refresh or Retry)
  - **Fail next save once** (triggers save rollback + Retry snackbar on next tap or Mark all read)
  - **Simulate empty response once** (triggers the `"No notices yet"` empty state)
- **Reset read state to default** to clear `SharedPreferences` overrides and reload initial mock flags.

## Architecture & Folder Structure

```text
lib/
├── core/
│   ├── router/app_router.dart
│   ├── storage/local_storage_service.dart
│   └── theme/{app_theme.dart, theme_controller.dart}
└── features/
    └── notices/
        ├── data/
        │   ├── datasources/mock_notice_dio_adapter.dart
        │   ├── models/notice_dto.dart
        │   └── repositories/notice_repository_impl.dart
        ├── domain/
        │   ├── entities/{debug_fault_config.dart, notice.dart, notice_filter.dart}
        │   └── repositories/notice_repository.dart
        └── presentation/
            ├── providers/{debug_fault_provider.dart, notices_controller.dart}
            ├── screens/notices_screen.dart
            └── widgets/{debug_controls_sheet.dart, notice_card.dart, notice_category_ui.dart, notice_filter_bar.dart, notice_skeleton_list.dart, notice_state_views.dart}
```

- **Strict layer boundary**: `presentation/` imports only `domain/` and `core/`, never `data/`. `noticeRepositoryProvider` is declared in `domain/` and overridden in `main.dart`.

## How to Run

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test
flutter run
```

> **Note on Windows builds**: This project uses `shared_preferences` and `url_launcher`, which require Windows Developer Mode enabled for symlink support when targeting Windows desktop (`start ms-settings:developers`). Android and Web run without Developer Mode.

## Key Decisions
1. **Custom Dio `HttpClientAdapter`**: Implementing `HttpClientAdapter` directly gives authentic Dio request/response serialization (`GET /notices`, `POST /notices/{id}/read`, `POST /notices/read-all`) without external mocking dependencies or a live backend.
2. **Keeping expanded unread notices visible while open**: When viewing the `Unread` filter, tapping an unread notice marks it read and decrements the badge immediately, while keeping that expanded card visible until collapsed so the student can finish reading the notice body without it disappearing under their finger.
3. **One-shot debug switches instead of random failures**: Guarantees reproducible verification of both the full-screen error state and optimistic save rollback.

## What Was Cut & Next Steps with More Time
- **Cut**: Multi-select batch actions, search bar, and push notification deep-linking (kept scope focused on a polished single-screen experience).
- **With more time**:
  - Add golden tests for Light/Dark and English/Bangla layouts.
  - Add integration tests against a running Android emulator and capture screenshots/demo recording in `docs/`.
  - Support relative localized timestamps (`"2h ago"`, `"Yesterday"`) derived from `server_time`.

## AI Usage Log
All prompts and design iterations are logged sequentially in [AI_PROMPTS.md](AI_PROMPTS.md).
