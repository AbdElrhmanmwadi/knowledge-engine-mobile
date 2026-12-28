import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/widgets/answer_text.dart';

class OutputCard extends StatelessWidget {
  const OutputCard({
    super.key,
    required this.label,
    required this.icon,
    required this.content,
    required this.accentColor,
    required this.card,
    required this.textSecondary,
  });

  final String label;
  final IconData icon;
  final String content;
  final Color accentColor;
  final Color card;
  final Color textSecondary;

  @override
  Widget build(BuildContext context) {
    final isEmpty = content.isEmpty;
    return Container(
      decoration: BoxDecoration(
        color: card,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: isEmpty
              ? Colors.white.withValues(alpha: 0.07)
              : accentColor.withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 0.h),
            child: Row(
              children: [
                Icon(icon, color: accentColor, size: 16.r),
                SizedBox(width: 8.w),
                Text(
                  label,
                  style: TextStyle(
                    color: accentColor,
                    fontWeight: FontWeight.w700,
                    fontSize: 12.sp,
                    letterSpacing: 0.8,
                  ),
                ),
                if (!isEmpty) ...[
                  const Spacer(),
                  Text(
                    '${content.length} chars',
                    style: TextStyle(color: textSecondary, fontSize: 11.sp),
                  ),
                ],
              ],
            ),
          ),
          Divider(color: Colors.white.withValues(alpha: 0.06), height: 20.h),
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 0.h, 16.w, 16.h),
            child: SelectableText.rich(
              answerSpan(
                isEmpty ? 'No output yet…' : content,
                TextStyle(
                  color: isEmpty
                      ? textSecondary.withValues(alpha: 0.5)
                      : Theme.of(context).colorScheme.onSurface,
                  fontSize: 14.sp,
                  height: 1.6,
                  fontStyle: isEmpty ? FontStyle.italic : FontStyle.normal,
                ),
              ),
              textDirection: isEmpty ? null : contentDirection(content),
            ),
          ),
        ],
      ),
    );
  }
}
