import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/notice.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.onTap,
    required this.onSwipeToggle,
  });

  final Notice notice;
  final bool isExpanded;
  final VoidCallback onTap;
  final VoidCallback onSwipeToggle;

  String _categoryLabel(NoticeCategory cat) => switch (cat) {
        NoticeCategory.classes => 'cat_classes'.tr(),
        NoticeCategory.exams => 'cat_exams'.tr(),
        NoticeCategory.general => 'cat_general'.tr(),
      };

  IconData _categoryIcon(NoticeCategory cat) => switch (cat) {
        NoticeCategory.exams => Icons.campaign_rounded,
        NoticeCategory.classes => Icons.videocam_rounded,
        NoticeCategory.general => Icons.description_rounded,
      };

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final lang = context.locale.languageCode;
    final isUnread = !notice.isRead;

    // স্ক্রিনশট ১: Unread কার্ডে গাঢ় টেক্সট ও হালকা #E6F6FA আইকন বক্স; Read কার্ড ফেইড হয়ে যায়
    final cardBg = isDark ? AppColors.darkSurface : Colors.white;
    final borderColor = isDark
        ? Colors.white.withValues(alpha: isUnread ? 0.14 : 0.06)
        : (isUnread ? AppColors.borderGrey : const Color(0xFFF3F4F6));

    final iconBoxBg = isUnread
        ? (isDark ? AppColors.darkUnreadTint : AppColors.iceTint)
        : (isDark
            ? Colors.white.withValues(alpha: 0.05)
            : const Color(0xFFF3F4F6));

    final iconColor = isUnread
        ? (isDark ? const Color(0xFF2DD4BF) : AppColors.textBody)
        : (isDark ? Colors.white24 : AppColors.textMutedGrey);

    final titleColor = isUnread
        ? (isDark ? Colors.white : AppColors.textBlack)
        : (isDark ? Colors.white38 : AppColors.textMutedGrey);

    final subColor = isUnread
        ? (isDark ? Colors.white60 : AppColors.textGrey)
        : (isDark ? Colors.white24 : AppColors.textMutedGrey);

    return Dismissible(
      key: ValueKey('dismiss_${notice.id}'),
      direction: DismissDirection.horizontal,
      confirmDismiss: (_) async {
        onSwipeToggle();
        return false;
      },
      background: _SwipeBg(
        alignment: Alignment.centerLeft,
        isUnread: isUnread,
      ),
      secondaryBackground: _SwipeBg(
        alignment: Alignment.centerRight,
        isUnread: isUnread,
      ),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: borderColor, width: 1.2),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(14),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // বামপাশের স্কয়ার আইকন বক্স
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: iconBoxBg,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          _categoryIcon(notice.category),
                          size: 22,
                          color: iconColor,
                        ),
                      ),
                      const SizedBox(width: 14),
                      // মাঝখানের টাইটেল + নিচে "2 h ago · Exams"
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              notice.localizedTitle(lang),
                              style: TextStyle(
                                fontSize: 15.5,
                                fontWeight: isUnread
                                    ? FontWeight.w700
                                    : FontWeight.w600,
                                color: titleColor,
                                height: 1.25,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '${notice.publishedAt} · ${_categoryLabel(notice.category)}',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w400,
                                color: subColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // ডানপাশে শুধু আনরিড হলে "New" দেখাবে
                      if (isUnread) ...[
                        const SizedBox(width: 10),
                        Text(
                          'badge_new'.tr(),
                          style: const TextStyle(
                            color: AppColors.tealPrimary,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ],
                  ),
                  // স্ক্রিনশট ১ (মাঝের স্ক্রিন): Notice opened (in place)
                  AnimatedSize(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeInOut,
                    alignment: Alignment.topLeft,
                    child: isExpanded
                        ? Padding(
                            padding: const EdgeInsets.only(top: 12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  height: 1,
                                  color: isDark
                                      ? Colors.white10
                                      : const Color(0xFFF3F4F6),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  notice.localizedBody(lang),
                                  style: TextStyle(
                                    fontSize: 14,
                                    height: 1.5,
                                    color: isDark
                                        ? Colors.white70
                                        : AppColors.textBody,
                                  ),
                                ),
                                if (notice.attachmentUrl != null) ...[
                                  const SizedBox(height: 10),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 5,
                                    ),
                                    decoration: BoxDecoration(
                                      color: isDark
                                          ? AppColors.darkUnreadTint
                                          : AppColors.iceTint,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Icon(
                                          Icons.link_rounded,
                                          size: 14,
                                          color: AppColors.tealPrimary,
                                        ),
                                        const SizedBox(width: 5),
                                        Text(
                                          'attachment_label'.tr(),
                                          style: const TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.tealPrimary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SwipeBg extends StatelessWidget {
  const _SwipeBg({
    required this.alignment,
    required this.isUnread,
  });

  final Alignment alignment;
  final bool isUnread;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: alignment,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: AppColors.tealPrimary.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(
        isUnread
            ? Icons.mark_email_read_outlined
            : Icons.mark_email_unread_outlined,
        color: AppColors.tealPrimary,
      ),
    );
  }
}
