// ignore_for_file: deprecated_member_use

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/notice.dart';
import '../providers/notices_provider.dart';
import '../widgets/notice_card.dart';
import '../widgets/notice_skeleton.dart';
import '../widgets/state_views.dart';

class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncState = ref.watch(noticesControllerProvider);
    final controller = ref.read(noticesControllerProvider.notifier);
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    // স্ক্রিনশট ১ (ডানপাশের স্ক্রিন): গাঢ় নেভি স্ন্যাকবার + কমলা-হলুদ RETRY
    ref.listen<AsyncValue<NoticesViewState>>(
      noticesControllerProvider,
      (prev, next) {
        final prevEvent = prev?.valueOrNull?.feedbackEvent;
        final nextEvent = next.valueOrNull?.feedbackEvent;
        if (nextEvent != null && nextEvent != prevEvent) {
          final messenger = ScaffoldMessenger.of(context);
          messenger.hideCurrentSnackBar();

          switch (nextEvent.type) {
            case NoticeFeedbackType.singleSaveFailed:
              messenger.showSnackBar(
                SnackBar(
                  backgroundColor: AppColors.textBlack,
                  behavior: SnackBarBehavior.floating,
                  margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  content: Text(
                    'save_failed_single'.tr(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  action: SnackBarAction(
                    label: 'retry'.tr().toUpperCase(),
                    textColor: const Color(0xFFF59E0B),
                    onPressed: () {
                      if (nextEvent.noticeId != null) {
                        controller.retryMarkAsRead(nextEvent.noticeId!);
                      }
                    },
                  ),
                ),
              );
            case NoticeFeedbackType.allSaveFailed:
              messenger.showSnackBar(
                SnackBar(
                  backgroundColor: AppColors.textBlack,
                  behavior: SnackBarBehavior.floating,
                  margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  content: Text(
                    'save_failed_all'.tr(),
                    style: const TextStyle(color: Colors.white),
                  ),
                  action: SnackBarAction(
                    label: 'retry'.tr().toUpperCase(),
                    textColor: const Color(0xFFF59E0B),
                    onPressed: controller.markAllAsRead,
                  ),
                ),
              );
            case NoticeFeedbackType.markedReadUndo:
            case NoticeFeedbackType.markedUnreadUndo:
              messenger.showSnackBar(
                SnackBar(
                  backgroundColor: AppColors.textBlack,
                  behavior: SnackBarBehavior.floating,
                  margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  content: Text(
                    nextEvent.type == NoticeFeedbackType.markedReadUndo
                        ? 'marked_read_undo'.tr()
                        : 'marked_unread_undo'.tr(),
                    style: const TextStyle(color: Colors.white),
                  ),
                  action: SnackBarAction(
                    label: 'undo'.tr().toUpperCase(),
                    textColor: const Color(0xFFF59E0B),
                    onPressed: () {
                      if (nextEvent.noticeId != null) {
                        controller.toggleReadBySwipe(nextEvent.noticeId!);
                      }
                    },
                  ),
                ),
              );
          }
        }
      },
    );

    final viewState = asyncState.valueOrNull;
    final unreadCount = viewState?.unreadCount ?? 0;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBg : Colors.white,
      appBar: AppBar(
        backgroundColor: isDark ? AppColors.darkBg : Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        titleSpacing: 18,
        // দীর্ঘ চাপ দিলে (Long press) ডিবাগ ফেইলিওর/রিসেট মেনু খুলবে, যাতে UI হুবহু স্ক্রিনশটের মতো ক্লিন থাকে
        title: GestureDetector(
          onLongPress: () => _showDebugSheet(context, controller, viewState),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'app_title'.tr(),
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: isDark ? Colors.white : AppColors.textBlack,
                  letterSpacing: -0.4,
                ),
              ),
              if (unreadCount > 0) ...[
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.iceTint,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    '$unreadCount',
                    style: const TextStyle(
                      color: AppColors.tealPrimary,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        actions: [
          // স্ক্রিনশট ১ অনুযায়ী ডানপাশে শুধু "Mark all read"
          if (viewState != null && asyncState.hasValue)
            Padding(
              padding: const EdgeInsets.only(right: 6),
              child: TextButton(
                onPressed: (viewState.isMarkingAll || unreadCount == 0)
                    ? null
                    : controller.markAllAsRead,
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.tealPrimary,
                  disabledForegroundColor:
                      AppColors.tealPrimary.withValues(alpha: 0.45),
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                ),
                child: Text(
                  'mark_all_read'.tr(),
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          // বাংলা / English টগল ও ডিবাগ অপশনের জন্য মিনিমাল মেনু
          // PopupMenuButton<String>(
          //   padding: EdgeInsets.zero,
          //   icon: Icon(
          //     Icons.more_horiz_rounded,
          //     size: 20,
          //     color: (viewState?.failNextArmed ?? false)
          //         ? AppColors.alertCoral
          //         : (isDark ? Colors.white54 : const Color(0xFF94A3B8)),
          //   ),
          //   onSelected: (value) {
          //     if (value == 'lang') {
          //       final nextLocale = context.locale.languageCode == 'en'
          //           ? const Locale('bn')
          //           : const Locale('en');
          //       context.setLocale(nextLocale);
          //     } else if (value == 'fail_once') {
          //       controller.armNextFailure();
          //       ScaffoldMessenger.of(context).showSnackBar(
          //         SnackBar(content: Text('debug_fail_armed'.tr())),
          //       );
          //     } else if (value == 'reset') {
          //       controller.resetDemoData();
          //     }
          //   },
          //   itemBuilder: (_) => [
          //     PopupMenuItem(
          //       value: 'lang',
          //       child: Text('language_toggle'.tr()),
          //     ),
          //     PopupMenuItem(
          //       value: 'fail_once',
          //       child: Text('debug_fail_next'.tr()),
          //     ),
          //     PopupMenuItem(
          //       value: 'reset',
          //       child: Text('debug_reset_data'.tr()),
          //     ),
          //   ],
          // ),
        ],
      ),
      body: asyncState.when(
        loading: () => const NoticeSkeletonList(),
        error: (_, __) => ErrorNoticesView(onRetry: controller.refresh),
        data: (data) {
          final visibleNotices = data.filteredNotices;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // স্ক্রিনশট ১ অনুযায়ী হুবহু Wrap চিপ অর্ডার: All | Unread | Exams (প্রথম লাইন), Classes (দ্বিতীয় লাইন)
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 4, 18, 14),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _ExactWireframeChip(
                      label: 'filter_all'.tr(),
                      selected: data.readFilter == ReadFilter.all &&
                          data.selectedCategory == null,
                      onTap: () {
                        controller.setReadFilter(ReadFilter.all);
                        controller.setCategoryFilter(null);
                      },
                    ),
                    _ExactWireframeChip(
                      label: 'filter_unread'.tr(),
                      selected: data.readFilter == ReadFilter.unread,
                      onTap: () {
                        controller.setReadFilter(
                          data.readFilter == ReadFilter.unread
                              ? ReadFilter.all
                              : ReadFilter.unread,
                        );
                      },
                    ),
                    _ExactWireframeChip(
                      label: 'cat_exams'.tr(),
                      selected: data.selectedCategory == NoticeCategory.exams,
                      onTap: () {
                        controller.setCategoryFilter(
                          data.selectedCategory == NoticeCategory.exams
                              ? null
                              : NoticeCategory.exams,
                        );
                      },
                    ),
                    _ExactWireframeChip(
                      label: 'cat_classes'.tr(),
                      selected: data.selectedCategory == NoticeCategory.classes,
                      onTap: () {
                        controller.setCategoryFilter(
                          data.selectedCategory == NoticeCategory.classes
                              ? null
                              : NoticeCategory.classes,
                        );
                      },
                    ),
                  ],
                ),
              ),
              Expanded(
                child: RefreshIndicator(
                  color: AppColors.tealPrimary,
                  onRefresh: controller.refresh,
                  child: visibleNotices.isEmpty
                      ? CustomScrollView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          slivers: [
                            SliverFillRemaining(
                              hasScrollBody: false,
                              child: EmptyNoticesView(
                                isUnreadFilter:
                                    data.readFilter == ReadFilter.unread,
                              ),
                            ),
                          ],
                        )
                      : ListView.separated(
                          physics: const AlwaysScrollableScrollPhysics(),
                          padding: const EdgeInsets.fromLTRB(18, 2, 18, 24),
                          itemCount: visibleNotices.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            final notice = visibleNotices[index];
                            return NoticeCard(
                              notice: notice,
                              isExpanded: data.expandedIds.contains(notice.id),
                              onTap: () => controller.onNoticeTap(notice.id),
                              onSwipeToggle: () =>
                                  controller.toggleReadBySwipe(notice.id),
                            );
                          },
                        ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _showDebugSheet(
    BuildContext context,
    NoticesController controller,
    NoticesViewState? viewState,
  ) {
    showModalBottomSheet<void>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.wifi_off_rounded),
              title: Text('debug_fail_next'.tr()),
              onTap: () {
                Navigator.pop(ctx);
                controller.armNextFailure();
              },
            ),
            ListTile(
              leading: const Icon(Icons.restore_rounded),
              title: Text('debug_reset_data'.tr()),
              onTap: () {
                Navigator.pop(ctx);
                controller.resetDemoData();
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _ExactWireframeChip extends StatelessWidget {
  const _ExactWireframeChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
        decoration: BoxDecoration(
          color: selected ? AppColors.tealPrimary : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected
                ? AppColors.tealPrimary
                : (isDark
                    ? Colors.white.withValues(alpha: 0.25)
                    : const Color(0xFFD1D5DB)),
            width: 1.2,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13.5,
            fontWeight: FontWeight.w600,
            color: selected
                ? Colors.white
                : (isDark
                    ? Colors.white.withValues(alpha: 0.75)
                    : AppColors.textGrey),
          ),
        ),
      ),
    );
  }
}
