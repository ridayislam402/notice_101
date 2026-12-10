import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_theme.dart';

/// Friendly empty state supporting both overall empty list and filtered/unread empty states.
class NoticeEmptyState extends StatelessWidget {
  const NoticeEmptyState({
    super.key,
    required this.isUnreadFilter,
    required this.isFiltered,
  });

  final bool isUnreadFilter;
  final bool isFiltered;

  @override
  Widget build(BuildContext context) {
    final colors = context.noticeColors;
    final spacing = context.appSpacing;

    final String title;
    final String subtitle;
    final IconData icon;

    if (isUnreadFilter) {
      title = 'empty_unread_title'.tr();
      subtitle = 'empty_unread_subtitle'.tr();
      icon = Icons.done_all_rounded;
    } else if (isFiltered) {
      title = 'empty_filtered_title'.tr();
      subtitle = 'empty_filtered_subtitle'.tr();
      icon = Icons.filter_list_off_rounded;
    } else {
      title = 'empty_title'.tr();
      subtitle = 'empty_subtitle'.tr();
      icon = Icons.campaign_rounded;
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Center(
              child: Padding(
                padding: EdgeInsets.all(spacing.xl),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 84,
                      height: 84,
                      decoration: BoxDecoration(
                        color: colors.softTint,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(icon, size: 38, color: colors.primaryAccent),
                    ),
                    SizedBox(height: spacing.lg),
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleMedium
                          ?.copyWith(fontSize: 18, fontWeight: FontWeight.w700),
                    ),
                    SizedBox(height: spacing.sm),
                    Text(
                      subtitle,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium
                          ?.copyWith(color: colors.inkSecondary),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Friendly error state with a clear Retry action.
class NoticeErrorState extends StatelessWidget {
  const NoticeErrorState({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final colors = context.noticeColors;
    final spacing = context.appSpacing;

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Center(
              child: Padding(
                padding: EdgeInsets.all(spacing.xl),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 84,
                      height: 84,
                      decoration: BoxDecoration(
                        color: colors.errorTint,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.warning_amber_rounded,
                        size: 38,
                        color: colors.errorAccent,
                      ),
                    ),
                    SizedBox(height: spacing.lg),
                    Text(
                      'error_title'.tr(),
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleMedium
                          ?.copyWith(fontSize: 18, fontWeight: FontWeight.w700),
                    ),
                    SizedBox(height: spacing.sm),
                    Text(
                      'error_subtitle'.tr(),
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium
                          ?.copyWith(color: colors.inkSecondary),
                    ),
                    SizedBox(height: spacing.xl),
                    FilledButton(onPressed: onRetry, child: Text('retry'.tr())),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
