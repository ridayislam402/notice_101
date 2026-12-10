import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_theme.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/entities/notice_filter.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_category_ui.dart';

/// Filter chip bar featuring All, Unread (with count badge), and category chips.
class NoticeFilterBar extends StatelessWidget {
  const NoticeFilterBar({
    super.key,
    required this.filter,
    required this.unreadCount,
    required this.onSelectAll,
    required this.onToggleUnread,
    required this.onToggleCategory,
  });

  final NoticeFilterState filter;
  final int unreadCount;
  final VoidCallback onSelectAll;
  final VoidCallback onToggleUnread;
  final ValueChanged<NoticeCategory> onToggleCategory;

  @override
  Widget build(BuildContext context) {
    final spacing = context.appSpacing;

    return Wrap(
      spacing: spacing.sm,
      runSpacing: spacing.sm,
      children: [
        _FilterPill(
          label: 'filter_all'.tr(),
          selected: filter.isAll,
          onTap: onSelectAll,
        ),
        _FilterPill(
          label: 'filter_unread'.tr(),
          selected: filter.unreadOnly,
          badgeCount: unreadCount,
          onTap: onToggleUnread,
        ),
        for (final category in NoticeCategory.values)
          _FilterPill(
            label: category.localizedLabel,
            selected: filter.category == category,
            onTap: () => onToggleCategory(category),
          ),
      ],
    );
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({
    required this.label,
    required this.selected,
    required this.onTap,
    this.badgeCount,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final int? badgeCount;

  @override
  Widget build(BuildContext context) {
    final colors = context.noticeColors;
    final spacing = context.appSpacing;
    final textColor = selected
        ? Theme.of(context).colorScheme.onPrimary
        : colors.inkSecondary;

    return Material(
      color: selected ? colors.primaryAccent : colors.chipUnselectedBg,
      shape: StadiumBorder(
        side: BorderSide(
          color: selected ? colors.primaryAccent : colors.chipUnselectedBorder,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        customBorder: const StadiumBorder(),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: spacing.md + spacing.xs,
            vertical: spacing.sm,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: textColor,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                ),
              ),
              if (badgeCount != null && badgeCount! > 0) ...[
                SizedBox(width: spacing.xs + 2),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: spacing.xs + 2,
                    vertical: 1,
                  ),
                  decoration: BoxDecoration(
                    color: selected
                        ? Colors.white.withValues(alpha: 0.25)
                        : colors.softTint,
                    borderRadius: BorderRadius.circular(spacing.chipRadius),
                  ),
                  child: Text(
                    '$badgeCount',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: selected ? Colors.white : colors.primaryAccent,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
