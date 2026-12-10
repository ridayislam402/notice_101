import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/theme/app_theme.dart';

/// Animated skeleton placeholders visible while notices are loading.
class NoticeSkeletonList extends StatefulWidget {
  const NoticeSkeletonList({super.key, this.itemCount = 5});

  final int itemCount;

  @override
  State<NoticeSkeletonList> createState() => _NoticeSkeletonListState();
}

class _NoticeSkeletonListState extends State<NoticeSkeletonList>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _pulse;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..repeat(reverse: true);
    _pulse = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.appSpacing;

    return AnimatedBuilder(
      animation: _pulse,
      builder: (context, _) {
        final colors = context.noticeColors;
        final barColor = Color.lerp(
          colors.skeletonBase,
          colors.skeletonHighlight,
          _pulse.value,
        )!;

        return ListView.separated(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.fromLTRB(
            spacing.lg,
            spacing.sm,
            spacing.lg,
            spacing.xl,
          ),
          itemCount: widget.itemCount,
          separatorBuilder: (_, _) => SizedBox(height: spacing.md),
          itemBuilder: (context, index) {
            return Container(
              padding: EdgeInsets.all(spacing.lg),
              decoration: BoxDecoration(
                color: colors.unreadSurface,
                borderRadius: BorderRadius.circular(spacing.cardRadius),
                border: Border.all(color: colors.readBorder),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: barColor,
                      borderRadius: BorderRadius.circular(
                        spacing.iconBoxRadius,
                      ),
                    ),
                  ),
                  SizedBox(width: spacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 14,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: barColor,
                            borderRadius: BorderRadius.circular(spacing.sm),
                          ),
                        ),
                        SizedBox(height: spacing.sm),
                        Container(
                          height: 12,
                          width: index.isEven ? 180 : 140,
                          decoration: BoxDecoration(
                            color: barColor,
                            borderRadius: BorderRadius.circular(spacing.sm),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
