import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_theme.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_category_ui.dart';

/// Expandable notice card with non-color-only unread indicators and swipe toggle.
class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.isSaving,
    required this.onTap,
    required this.onSwipeToggle,
    required this.onOpenAttachment,
  });

  final Notice notice;
  final bool isExpanded;
  final bool isSaving;
  final VoidCallback onTap;
  final VoidCallback onSwipeToggle;
  final ValueChanged<String> onOpenAttachment;

  @override
  Widget build(BuildContext context) {
    final colors = context.noticeColors;
    final spacing = context.appSpacing;
    final langCode = context.locale.languageCode;
    final title = notice.titleFor(langCode);
    final body = notice.bodyFor(langCode);
    final isUnread = !notice.isRead;

    final cardColor = isUnread ? colors.unreadSurface : colors.readSurface;
    final borderColor = isUnread ? colors.unreadBorder : colors.readBorder;
    final titleStyle = Theme.of(context).textTheme.titleMedium?.copyWith(
      fontWeight: isUnread ? FontWeight.w700 : FontWeight.w500,
      color: isUnread ? colors.inkPrimary : colors.inkSecondary,
    );
    final metaStyle = Theme.of(context).textTheme.bodySmall?.copyWith(
      color: isUnread ? colors.inkSecondary : colors.inkMuted,
      fontSize: 12.5,
    );

    final semanticsLabel = isUnread
        ? 'semantics_unread_notice'.tr(namedArgs: {'title': title})
        : 'semantics_read_notice'.tr(namedArgs: {'title': title});

    return Semantics(
      label: semanticsLabel,
      button: true,
      child: Dismissible(
        key: ValueKey('dismiss_${notice.id}'),
        direction: DismissDirection.horizontal,
        confirmDismiss: (_) async {
          onSwipeToggle();
          return false;
        },
        background: _SwipeActionBackground(
          alignment: Alignment.centerLeft,
          isUnread: isUnread,
        ),
        secondaryBackground: _SwipeActionBackground(
          alignment: Alignment.centerRight,
          isUnread: isUnread,
        ),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(spacing.cardRadius),
            border: Border.all(color: borderColor, width: isUnread ? 1.3 : 1),
            boxShadow: isUnread
                ? [
                    BoxShadow(
                      color: colors.primaryAccent.withValues(alpha: 0.06),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ]
                : null,
          ),
          child: Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(spacing.cardRadius),
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(spacing.cardRadius),
              child: Padding(
                padding: EdgeInsets.all(spacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _CategoryIconBox(
                          category: notice.category,
                          isUnread: isUnread,
                        ),
                        SizedBox(width: spacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(title, style: titleStyle),
                              SizedBox(height: spacing.xs),
                              Text(
                                '${notice.publishedAt} · ${notice.category.localizedLabel}',
                                style: metaStyle,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(width: spacing.sm),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            if (isUnread) _NewBadge(isSaving: isSaving),
                            if (isUnread) SizedBox(height: spacing.xs),
                            Icon(
                              isExpanded
                                  ? Icons.keyboard_arrow_up_rounded
                                  : Icons.keyboard_arrow_down_rounded,
                              size: 20,
                              color: isUnread
                                  ? colors.primaryAccent
                                  : colors.inkMuted,
                            ),
                          ],
                        ),
                      ],
                    ),
                    AnimatedSize(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOutCubic,
                      alignment: Alignment.topLeft,
                      child: isExpanded
                          ? _ExpandedNoticeBody(
                              body: body,
                              link: notice.link,
                              onOpenAttachment: onOpenAttachment,
                            )
                          : const SizedBox.shrink(),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoryIconBox extends StatelessWidget {
  const _CategoryIconBox({required this.category, required this.isUnread});

  final NoticeCategory category;
  final bool isUnread;

  @override
  Widget build(BuildContext context) {
    final colors = context.noticeColors;
    final spacing = context.appSpacing;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: isUnread ? colors.softTint : colors.chipUnselectedBg,
            borderRadius: BorderRadius.circular(spacing.iconBoxRadius),
            border: isUnread
                ? null
                : Border.all(color: colors.readBorder, width: 1),
          ),
          child: Icon(
            category.icon,
            size: 22,
            color: isUnread ? colors.primaryAccent : colors.inkMuted,
          ),
        ),
        if (isUnread)
          Positioned(
            top: -2,
            right: -2,
            child: Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                color: colors.primaryAccent,
                shape: BoxShape.circle,
                border: Border.all(color: colors.unreadSurface, width: 1.5),
              ),
            ),
          ),
      ],
    );
  }
}

class _NewBadge extends StatelessWidget {
  const _NewBadge({required this.isSaving});

  final bool isSaving;

  @override
  Widget build(BuildContext context) {
    final colors = context.noticeColors;
    final spacing = context.appSpacing;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: spacing.sm,
        vertical: spacing.xs / 2,
      ),
      decoration: BoxDecoration(
        color: colors.softTint,
        borderRadius: BorderRadius.circular(spacing.chipRadius),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: colors.primaryAccent,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: spacing.xs),
          Text(
            'badge_new'.tr(),
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: colors.primaryAccent,
            ),
          ),
          if (isSaving) ...[
            SizedBox(width: spacing.xs),
            SizedBox(
              width: 10,
              height: 10,
              child: CircularProgressIndicator(
                strokeWidth: 1.5,
                color: colors.primaryAccent,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _ExpandedNoticeBody extends StatelessWidget {
  const _ExpandedNoticeBody({
    required this.body,
    required this.link,
    required this.onOpenAttachment,
  });

  final String body;
  final String? link;
  final ValueChanged<String> onOpenAttachment;

  @override
  Widget build(BuildContext context) {
    final colors = context.noticeColors;
    final spacing = context.appSpacing;

    return Padding(
      padding: EdgeInsets.only(top: spacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Divider(height: 1, color: colors.readBorder),
          SizedBox(height: spacing.md),
          Text(
            body,
            style: Theme.of(context).textTheme.bodyMedium
                ?.copyWith(color: colors.inkPrimary),
          ),
          if (link != null && link!.isNotEmpty) ...[
            SizedBox(height: spacing.md),
            ActionChip(
              avatar: Icon(
                Icons.attach_file_rounded,
                size: 16,
                color: colors.primaryAccent,
              ),
              label: Text(
                'attachment_label'.tr(),
                style: TextStyle(
                  color: colors.primaryAccent,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
              backgroundColor: colors.softTint,
              side: BorderSide(color: colors.unreadBorder),
              shape: StadiumBorder(
                side: BorderSide(color: colors.unreadBorder),
              ),
              onPressed: () => onOpenAttachment(link!),
            ),
          ],
        ],
      ),
    );
  }
}

class _SwipeActionBackground extends StatelessWidget {
  const _SwipeActionBackground({
    required this.alignment,
    required this.isUnread,
  });

  final Alignment alignment;
  final bool isUnread;

  @override
  Widget build(BuildContext context) {
    final colors = context.noticeColors;
    final spacing = context.appSpacing;
    final isLeft = alignment == Alignment.centerLeft;

    return Container(
      alignment: alignment,
      padding: EdgeInsets.symmetric(horizontal: spacing.xl),
      decoration: BoxDecoration(
        color: colors.softTint,
        borderRadius: BorderRadius.circular(spacing.cardRadius),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isLeft) ...[
            Icon(
              isUnread
                  ? Icons.mark_email_read_outlined
                  : Icons.mark_email_unread_outlined,
              color: colors.primaryAccent,
            ),
            SizedBox(width: spacing.sm),
          ],
          Text(
            isUnread ? 'swipe_mark_read'.tr() : 'swipe_mark_unread'.tr(),
            style: TextStyle(
              color: colors.primaryAccent,
              fontWeight: FontWeight.w700,
            ),
          ),
          if (!isLeft) ...[
            SizedBox(width: spacing.sm),
            Icon(
              isUnread
                  ? Icons.mark_email_read_outlined
                  : Icons.mark_email_unread_outlined,
              color: colors.primaryAccent,
            ),
          ],
        ],
      ),
    );
  }
}
