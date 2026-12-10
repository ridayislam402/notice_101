import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_101/core/theme/app_theme.dart';
import 'package:notice_101/core/theme/theme_controller.dart';
import 'package:notice_101/features/notices/presentation/providers/debug_fault_provider.dart';
import 'package:notice_101/features/notices/presentation/providers/notices_controller.dart';

/// Bottom sheet exposing language, appearance, and deterministic one-shot fault switches.
class DebugControlsSheet extends ConsumerWidget {
  const DebugControlsSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.noticeColors;
    final spacing = context.appSpacing;
    final faultConfig = ref.watch(debugFaultControllerProvider);
    final faultNotifier = ref.read(debugFaultControllerProvider.notifier);
    final themeMode = ref.watch(themeModeControllerProvider);
    final currentLocale = context.locale;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          spacing.lg,
          spacing.sm,
          spacing.lg,
          spacing.xl,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 36,
                  height: 4,
                  margin: EdgeInsets.only(bottom: spacing.lg),
                  decoration: BoxDecoration(
                    color: colors.inkMuted.withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(spacing.xs),
                  ),
                ),
              ),
              Text(
                'debug_sheet_title'.tr(),
                style: Theme.of(context).textTheme.titleLarge,
              ),
              SizedBox(height: spacing.lg),
              Text(
                'language_label'.tr(),
                style: Theme.of(context).textTheme.labelMedium,
              ),
              SizedBox(height: spacing.sm),
              SegmentedButton<String>(
                segments: [
                  ButtonSegment(value: 'en', label: Text('language_en'.tr())),
                  ButtonSegment(value: 'bn', label: Text('language_bn'.tr())),
                ],
                selected: {currentLocale.languageCode},
                onSelectionChanged: (values) {
                  context.setLocale(Locale(values.first));
                },
              ),
              SizedBox(height: spacing.lg),
              Text(
                'theme_label'.tr(),
                style: Theme.of(context).textTheme.labelMedium,
              ),
              SizedBox(height: spacing.sm),
              SegmentedButton<ThemeMode>(
                segments: [
                  ButtonSegment(
                    value: ThemeMode.system,
                    label: Text('theme_system'.tr()),
                  ),
                  ButtonSegment(
                    value: ThemeMode.light,
                    label: Text('theme_light'.tr()),
                  ),
                  ButtonSegment(
                    value: ThemeMode.dark,
                    label: Text('theme_dark'.tr()),
                  ),
                ],
                selected: {themeMode},
                onSelectionChanged: (values) {
                  ref
                      .read(themeModeControllerProvider.notifier)
                      .setThemeMode(values.first);
                },
              ),
              SizedBox(height: spacing.lg),
              Divider(color: colors.readBorder),
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                title: Text('debug_fail_next_load'.tr()),
                subtitle: Text('debug_fail_next_load_sub'.tr()),
                value: faultConfig.failNextLoad,
                onChanged: faultNotifier.setFailNextLoad,
              ),
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                title: Text('debug_fail_next_save'.tr()),
                subtitle: Text('debug_fail_next_save_sub'.tr()),
                value: faultConfig.failNextSave,
                onChanged: faultNotifier.setFailNextSave,
              ),
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                title: Text('debug_empty_next_load'.tr()),
                subtitle: Text('debug_empty_next_load_sub'.tr()),
                value: faultConfig.emptyNextLoad,
                onChanged: faultNotifier.setEmptyNextLoad,
              ),
              SizedBox(height: spacing.md),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.of(context).pop();
                    ref
                        .read(noticesControllerProvider.notifier)
                        .resetDemoState();
                  },
                  icon: const Icon(Icons.restart_alt_rounded),
                  label: Text('debug_reset_state'.tr()),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
