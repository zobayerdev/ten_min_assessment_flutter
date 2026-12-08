import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class NoticeSkeletonList extends StatelessWidget {
  const NoticeSkeletonList({super.key, this.itemCount = 5});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final baseColor =
        isDark ? const Color(0xFF1E293B) : const Color(0xFFE5E7EB);
    final highlightColor =
        isDark ? const Color(0xFF334155) : const Color(0xFFF3F4F6);

    return Shimmer.fromColors(
      baseColor: baseColor,
      highlightColor: highlightColor,
      child: ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
        itemCount: itemCount,
        separatorBuilder: (_, __) => const SizedBox(height: 18),
        itemBuilder: (_, __) => Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // স্ক্রিনশট ২ (Loading): বামপাশের রাউন্ডেড স্কয়ার বক্স
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: baseColor,
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            const SizedBox(width: 14),
            // ডানপাশের ২টি লাইন (উপরেরটি লম্বা, নিচেরটি অর্ধেক)
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 12,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: baseColor,
                      borderRadius: BorderRadius.circular(6),
                    ),
                  ),
                  const SizedBox(height: 10),
                  FractionallySizedBox(
                    widthFactor: 0.58,
                    child: Container(
                      height: 12,
                      decoration: BoxDecoration(
                        color: baseColor,
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
