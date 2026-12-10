# AI Prompts Log

Prompts used during the Notice 101 build, recorded sequentially:

1. **Initial brief & scaffold request**
   > "eita kore daw flutter die" (with the Notice 101 specification PDF attached covering single-screen notice board, Loading/Empty/Error states, 5-second mock API delay, optimistic mark-as-read & mark-all-read with rollback, Bangla & English with `easy_localization`, Riverpod codegen, GoRouter, Dio mock adapter, Freezed, light/dark theme, and bonus features).

2. **Architecture & layer isolation verification**
   - Designed feature-first structure `lib/features/notices/{data,domain,presentation}` where `noticeRepositoryProvider` lives as an overridable boundary in `domain/` and is wired in `main.dart`, ensuring `presentation/` never imports `data/`.

3. **Mock Dio adapter & persistence design**
   - Implemented `MockNoticeDioAdapter` implementing `HttpClientAdapter` on `Dio` serving `assets/mock/notices.json` (12 English/Bangla notices) with 5-second load delay, in-memory read state, `SharedPreferences` persistence across restarts, and deterministic one-shot debug fault switches (`failNextLoad`, `failNextSave`, `emptyNextLoad`).

4. **UI/UX, theme tokens, & bonus features**
   - Built `NoticeColors` and `AppSpacing` `ThemeExtension`s for light and dark modes (`#0891B2`, `#E6F6FA`, `#0F2530`, `#E5484D`), skeleton placeholders, empty/caught-up/error views, non-color-only unread indicators, in-place expansion, category filter chips, swipe-to-toggle with Undo snackbar, and attachment link chips.

5. **Verification & static analysis**
   - Generated Riverpod/Freezed/JSON files with `build_runner`, migrated imports to `package:material_ui/material_ui.dart` for Flutter 3.50+, added unit and widget tests, and verified `dart format`, `flutter analyze`, and `flutter test`.
