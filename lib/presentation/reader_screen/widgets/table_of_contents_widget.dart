import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';
import '../reader_screen.dart';

class TableOfContentsWidget extends StatelessWidget {
  final List<ChapterData> chapters;
  final int currentChapterIndex;
  final Color textColor;
  final Color bgColor;
  final ValueChanged<int> onChapterTap;
  final VoidCallback onClose;
  final bool embedded;

  const TableOfContentsWidget({
    super.key,
    required this.chapters,
    required this.currentChapterIndex,
    required this.textColor,
    required this.bgColor,
    required this.onChapterTap,
    required this.onClose,
    this.embedded = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark =
        bgColor == AppTheme.darkReaderBackground ||
        bgColor == AppTheme.amoledBackground;
    final panelBg = isDark ? const Color(0xFF231F1A) : AppTheme.surface;
    final borderColor = isDark
        ? Colors.white.withAlpha(20)
        : AppTheme.outlineVariant;

    return Container(
      decoration: BoxDecoration(
        color: panelBg,
        border: Border(right: BorderSide(color: borderColor, width: 1)),
        boxShadow: embedded
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withAlpha(38),
                  blurRadius: 20,
                  offset: const Offset(4, 0),
                ),
              ],
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 8, 8),
              child: Row(
                children: [
                  Text(
                    'Contents',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: isDark
                          ? AppTheme.darkReaderText
                          : AppTheme.onSurface,
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    onPressed: onClose,
                    icon: Icon(
                      Icons.close_rounded,
                      color: isDark
                          ? AppTheme.darkReaderText.withAlpha(153)
                          : AppTheme.outline,
                      size: 20,
                    ),
                  ),
                ],
              ),
            ),
            Container(height: 1, color: borderColor),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: chapters.length,
                itemBuilder: (context, index) {
                  final chapter = chapters[index];
                  final isCurrent = index == currentChapterIndex;

                  return Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () => onChapterTap(index),
                      splashColor: AppTheme.primaryMuted,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: isCurrent
                              ? AppTheme.primaryMuted
                              : Colors.transparent,
                          border: isCurrent
                              ? const Border(
                                  left: BorderSide(
                                    color: AppTheme.primary,
                                    width: 3,
                                  ),
                                )
                              : null,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              chapter.title,
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 13,
                                fontWeight: isCurrent
                                    ? FontWeight.w600
                                    : FontWeight.w400,
                                color: isCurrent
                                    ? AppTheme.primary
                                    : (isDark
                                          ? AppTheme.darkReaderText
                                          : AppTheme.onSurface),
                                height: 1.3,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              chapter.readingTime,
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 11,
                                color: isDark
                                    ? AppTheme.darkReaderText.withAlpha(115)
                                    : AppTheme.outline,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
