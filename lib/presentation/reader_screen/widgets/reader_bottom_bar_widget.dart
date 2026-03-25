import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';

class ReaderBottomBar extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final int minutesLeft;
  final Color textColor;
  final Color bgColor;
  final VoidCallback onSettings;
  final VoidCallback onPrevPage;
  final VoidCallback onNextPage;

  const ReaderBottomBar({
    super.key,
    required this.currentPage,
    required this.totalPages,
    required this.minutesLeft,
    required this.textColor,
    required this.bgColor,
    required this.onSettings,
    required this.onPrevPage,
    required this.onNextPage,
  });

  String get _etaString {
    if (minutesLeft < 60) return '${minutesLeft}m left';
    final h = minutesLeft ~/ 60;
    final m = minutesLeft % 60;
    return m == 0 ? '${h}h left' : '${h}h ${m}m left';
  }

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
        border: Border(top: BorderSide(color: borderColor, width: 1)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          child: Row(
            children: [
              IconButton(
                onPressed: onPrevPage,
                icon: Icon(
                  Icons.chevron_left_rounded,
                  color: textColor,
                  size: 26,
                ),
              ),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Page ${currentPage + 1} of $totalPages',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: textColor.withAlpha(179),
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      _etaString,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 11,
                        color: textColor.withAlpha(115),
                      ),
                    ),
                  ],
                ),
              ),
              // Bookmark button
              IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.bookmark_border_rounded,
                  color: textColor.withAlpha(179),
                  size: 22,
                ),
              ),
              // Settings button
              IconButton(
                onPressed: onSettings,
                icon: Icon(
                  Icons.text_fields_rounded,
                  color: textColor.withAlpha(179),
                  size: 22,
                ),
              ),
              IconButton(
                onPressed: onNextPage,
                icon: Icon(
                  Icons.chevron_right_rounded,
                  color: textColor,
                  size: 26,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
