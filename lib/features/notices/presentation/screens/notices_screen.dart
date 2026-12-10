import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_101/core/theme/app_theme.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/presentation/providers/debug_fault_provider.dart';
import 'package:notice_101/features/notices/presentation/providers/notices_controller.dart';
import 'package:notice_101/features/notices/presentation/widgets/debug_controls_sheet.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_card.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_filter_bar.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_skeleton_list.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_state_views.dart';
import 'package:url_launcher/url_launcher.dart';

/// Single-screen notice board displaying notices with in-place expansion and optimistic read state.
class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.noticeColors;
    final spacing = context.appSpacing;
    final asyncBoard = ref.watch(noticesControllerProvider);
    final controller = ref.read(noticesControllerProvider.notifier);
    final faultConfig = ref.watch(debugFaultControllerProvider);
    final hasActiveFault =
        faultConfig.failNextLoad ||
        faultConfig.failNextSave ||
        faultConfig.emptyNextLoad;

    ref.listen<AsyncValue<NoticesBoardState>>(noticesControllerProvider, (
      prev,
      next,
    ) {
      final event = next.asData?.value.pendingEvent;
      if (event == null) return;
      controller.consumeEvent();
      _handleUiEvent(context, controller, event);
    });

    final board = asyncBoard.asData?.value;
    final unreadCount = board?.unreadCount ?? 0;
    final canMarkAll =
        board != null && unreadCount > 0 && !board.isMarkingAllRead;

    return Scaffold(
      appBar: AppBar(
        titleSpacing: spacing.lg,
        title: Row(
          children: [
            Flexible(
              child: Text('app_title'.tr(), overflow: TextOverflow.ellipsis),
            ),
            if (board != null && unreadCount > 0) ...[
              SizedBox(width: spacing.sm),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: spacing.sm + 2,
                  vertical: spacing.xs / 2 + 1,
                ),
                decoration: BoxDecoration(
                  color: colors.softTint,
                  borderRadius: BorderRadius.circular(spacing.chipRadius),
                ),
                child: Text(
                  'unread_badge_count'.tr(namedArgs: {'count': '$unreadCount'}),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: colors.primaryAccent,
                  ),
                ),
              ),
            ],
          ],
        ),
        actions: [
          if (board != null && board.notices.isNotEmpty)
            TextButton(
              onPressed: canMarkAll ? controller.markAllAsRead : null,
              style: TextButton.styleFrom(
                foregroundColor: colors.primaryAccent,
                disabledForegroundColor: colors.inkMuted,
                textStyle: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
              child: Text('mark_all_read'.tr()),
            ),
          IconButton(
            tooltip: 'tooltip_language'.tr(),
            onPressed: () {
              final nextLocale = context.locale.languageCode == 'en'
                  ? const Locale('bn')
                  : const Locale('en');
              context.setLocale(nextLocale);
            },
            icon: Text(
              context.locale.languageCode == 'en' ? 'বাং' : 'EN',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 13,
                color: colors.primaryAccent,
              ),
            ),
          ),
          IconButton(
            tooltip: 'tooltip_controls'.tr(),
            onPressed: () {
              showModalBottomSheet<void>(
                context: context,
                showDragHandle: false,
                isScrollControlled: true,
                builder: (_) => const DebugControlsSheet(),
              );
            },
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(Icons.tune_rounded, color: colors.inkSecondary),
                if (hasActiveFault)
                  Positioned(
                    top: -2,
                    right: -2,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: colors.errorAccent,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          SizedBox(width: spacing.xs),
        ],
      ),
      body: asyncBoard.when(
        loading: () => const NoticeSkeletonList(),
        error: (_, _) => RefreshIndicator(
          color: colors.primaryAccent,
          onRefresh: () => controller.refresh(),
          child: NoticeErrorState(
            onRetry: () => controller.refresh(showSkeleton: true),
          ),
        ),
        data: (state) {
          final visibleNotices = state.visibleNotices;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (state.notices.isNotEmpty)
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    spacing.lg,
                    spacing.xs,
                    spacing.lg,
                    spacing.md,
                  ),
                  child: NoticeFilterBar(
                    filter: state.filter,
                    unreadCount: state.unreadCount,
                    onSelectAll: controller.selectAllFilter,
                    onToggleUnread: controller.toggleUnreadFilter,
                    onToggleCategory: controller.toggleCategoryFilter,
                  ),
                ),
              Expanded(
                child: RefreshIndicator(
                  color: colors.primaryAccent,
                  onRefresh: () => controller.refresh(),
                  child: visibleNotices.isEmpty
                      ? NoticeEmptyState(
                          isUnreadFilter:
                              state.notices.isNotEmpty &&
                              state.filter.unreadOnly,
                          isFiltered:
                              state.notices.isNotEmpty && !state.filter.isAll,
                        )
                      : _NoticesList(
                          notices: visibleNotices,
                          expandedIds: state.expandedIds,
                          savingIds: state.savingIds,
                          onTapNotice: controller.onNoticeTap,
                          onSwipeToggle: controller.toggleReadBySwipe,
                          onOpenAttachment: (url) =>
                              _openAttachment(context, url),
                        ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _handleUiEvent(
    BuildContext context,
    NoticesController controller,
    NoticeUiEvent event,
  ) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();

    final SnackBar snackBar = event.when(
      saveReadFailed: (id) => SnackBar(
        content: Text('save_failed_mark_read'.tr()),
        action: SnackBarAction(
          label: 'retry_caps'.tr(),
          onPressed: () => controller.retryMarkAsRead(id),
        ),
      ),
      saveUnreadFailed: (id) => SnackBar(
        content: Text('save_failed_mark_unread'.tr()),
        action: SnackBarAction(
          label: 'retry_caps'.tr(),
          onPressed: () => controller.retryMarkAsUnread(id),
        ),
      ),
      markAllFailed: () => SnackBar(
        content: Text('save_failed_mark_all'.tr()),
        action: SnackBarAction(
          label: 'retry_caps'.tr(),
          onPressed: () => controller.markAllAsRead(),
        ),
      ),
      markedReadWithUndo: (id) => SnackBar(
        content: Text('marked_as_read'.tr()),
        action: SnackBarAction(
          label: 'undo_caps'.tr(),
          onPressed: () => controller.undoReadChange(id, revertToRead: false),
        ),
      ),
      markedUnreadWithUndo: (id) => SnackBar(
        content: Text('marked_as_unread'.tr()),
        action: SnackBarAction(
          label: 'undo_caps'.tr(),
          onPressed: () => controller.undoReadChange(id, revertToRead: true),
        ),
      ),
      allMarkedRead: () => SnackBar(content: Text('all_marked_as_read'.tr())),
      readStateReset: () => SnackBar(content: Text('debug_reset_done'.tr())),
    );

    messenger.showSnackBar(snackBar);
  }

  Future<void> _openAttachment(BuildContext context, String url) async {
    final uri = Uri.tryParse(url);
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();

    if (uri == null) {
      messenger.showSnackBar(
        SnackBar(content: Text('attachment_cannot_open'.tr())),
      );
      return;
    }

    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched && context.mounted) {
        messenger.showSnackBar(
          SnackBar(
            content: Text('attachment_opened'.tr(namedArgs: {'url': url})),
          ),
        );
      }
    } catch (_) {
      if (context.mounted) {
        messenger.showSnackBar(
          SnackBar(
            content: Text('attachment_opened'.tr(namedArgs: {'url': url})),
          ),
        );
      }
    }
  }
}

class _NoticesList extends StatelessWidget {
  const _NoticesList({
    required this.notices,
    required this.expandedIds,
    required this.savingIds,
    required this.onTapNotice,
    required this.onSwipeToggle,
    required this.onOpenAttachment,
  });

  final List<Notice> notices;
  final Set<String> expandedIds;
  final Set<String> savingIds;
  final ValueChanged<String> onTapNotice;
  final ValueChanged<String> onSwipeToggle;
  final ValueChanged<String> onOpenAttachment;

  @override
  Widget build(BuildContext context) {
    final spacing = context.appSpacing;

    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(
        spacing.lg,
        spacing.xs,
        spacing.lg,
        spacing.xl,
      ),
      itemCount: notices.length,
      separatorBuilder: (_, _) => SizedBox(height: spacing.md),
      itemBuilder: (context, index) {
        final notice = notices[index];
        return NoticeCard(
          notice: notice,
          isExpanded: expandedIds.contains(notice.id),
          isSaving: savingIds.contains(notice.id),
          onTap: () => onTapNotice(notice.id),
          onSwipeToggle: () => onSwipeToggle(notice.id),
          onOpenAttachment: onOpenAttachment,
        );
      },
    );
  }
}
