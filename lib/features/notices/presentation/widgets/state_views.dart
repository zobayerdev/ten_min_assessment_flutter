// ignore_for_file: deprecated_member_use

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';

class EmptyNoticesView extends StatelessWidget {
  const EmptyNoticesView({
    super.key,
    required this.isUnreadFilter,
  });

  final bool isUnreadFilter;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // স্ক্রিনশট ২ (Empty): #E6F6FA গোল বৃত্তের ভেতর মেগাফোন আইকন
            Container(
              width: 84,
              height: 84,
              decoration: BoxDecoration(
                color: isDark ? AppColors.darkUnreadTint : AppColors.iceTint,
                shape: BoxShape.circle,
              ),
              child: Icon(
                isUnreadFilter
                    ? Icons.check_circle_outline_rounded
                    : Icons.campaign_rounded,
                size: 38,
                color:
                    isDark ? const Color(0xFF2DD4BF) : AppColors.textGrey,
              ),
            ),
            const SizedBox(height: 18),
            Text(
              isUnreadFilter ? 'caught_up_title'.tr() : 'empty_title'.tr(),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: isDark ? Colors.white : AppColors.textBlack,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              isUnreadFilter
                  ? 'caught_up_subtitle'.tr()
                  : 'empty_subtitle'.tr(),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                height: 1.4,
                color: isDark ? Colors.white60 : AppColors.textGrey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ErrorNoticesView extends StatelessWidget {
  const ErrorNoticesView({
    super.key,
    required this.onRetry,
  });

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // স্ক্রিনশট ২ (Error): হালকা গোলাপি গোল বৃত্তের ভেতর ত্রিভুজ সতর্কতা চিহ্ন
            Container(
              width: 84,
              height: 84,
              decoration: BoxDecoration(
                color: isDark
                    ? AppColors.alertCoral.withValues(alpha: 0.2)
                    : const Color(0xFFFDECEC),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.warning_amber_rounded,
                size: 38,
                color: AppColors.textGrey,
              ),
            ),
            const SizedBox(height: 18),
            Text(
              'error_title'.tr(),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: isDark ? Colors.white : AppColors.textBlack,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'error_subtitle'.tr(),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                height: 1.4,
                color: isDark ? Colors.white60 : AppColors.textGrey,
              ),
            ),
            const SizedBox(height: 18),
            // স্ক্রিনশট ২ (Error): টিল কালারের পিল আকৃতির Retry বাটন
            FilledButton(
              onPressed: onRetry,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.tealPrimary,
                foregroundColor: Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(
                  horizontal: 28,
                  vertical: 11,
                ),
                shape: const StadiumBorder(),
              ),
              child: Text(
                'retry'.tr(),
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
