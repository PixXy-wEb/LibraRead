import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';

class ReaderTopBar extends StatelessWidget {
  final String title;
  final String chapterTitle;
  final double progress;
  final Color textColor;
  final Color bgColor;
  final VoidCallback onBack;
  final VoidCallback onToc;

  const ReaderTopBar({
    super.key,
    required this.title,
    required this.chapterTitle,
    required this.progress,
    required this.textColor,
    required this.bgColor,
    required this.onBack,
    required this.onToc,
  });

  @override
  Widget build(BuildContext context) {
    final isDark =
        bgColor == AppTheme.darkReaderBackground ||
        bgColor == AppTheme.amoledBackground;
    final barBg = isDark ? bgColor.withAlpha(242) : bgColor.withAlpha(245);
    final borderColor = isDark
        ? Colors.white.withAlpha(20)
        : AppTheme.outlineVariant;

    return Container(
      decoration: BoxDecoration(
        color: barBg,
        border: Border(bottom: BorderSide(color: borderColor, width: 1)),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              child: Row(
                children: [
                  IconButton(
                    onPressed: onBack,
                    icon: Icon(
                      Icons.arrow_back_rounded,
                      color: textColor,
                      size: 22,
                    ),
                    style: IconButton.styleFrom(
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        Text(
                          title,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: textColor,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 1),
                        Text(
                          chapterTitle,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 10,
                            color: textColor.withAlpha(140),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: onToc,
                    icon: Icon(
                      Icons.format_list_bulleted_rounded,
                      color: textColor,
                      size: 22,
                    ),
                    style: IconButton.styleFrom(
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                  ),
                ],
              ),
            ),
            // Progress bar
            LinearProgressIndicator(
              value: progress,
              backgroundColor: textColor.withAlpha(20),
              valueColor: AlwaysStoppedAnimation(AppTheme.primary),
              minHeight: 2,
            ),
          ],
        ),
      ),
    );
  }
}
