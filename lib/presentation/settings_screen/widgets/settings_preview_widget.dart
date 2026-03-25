import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';
import '../../reader_screen/reader_screen.dart';

class SettingsPreviewWidget extends StatelessWidget {
  final double fontSize;
  final double lineSpacing;
  final String fontFamily;
  final ReaderTheme theme;
  final bool expanded;

  const SettingsPreviewWidget({
    super.key,
    required this.fontSize,
    required this.lineSpacing,
    required this.fontFamily,
    required this.theme,
    this.expanded = false,
  });

  Color get _bgColor {
    switch (theme) {
      case ReaderTheme.light:
        return AppTheme.surface;
      case ReaderTheme.sepia:
        return AppTheme.sepiaBackground;
      case ReaderTheme.dark:
        return AppTheme.darkReaderBackground;
      case ReaderTheme.amoled:
        return AppTheme.amoledBackground;
    }
  }

  Color get _textColor {
    switch (theme) {
      case ReaderTheme.light:
        return AppTheme.onSurface;
      case ReaderTheme.sepia:
        return AppTheme.sepiaText;
      case ReaderTheme.dark:
        return AppTheme.darkReaderText;
      case ReaderTheme.amoled:
        return AppTheme.amoledText;
    }
  }

  TextStyle _buildBodyStyle() {
    switch (fontFamily) {
      case 'Georgia':
        return TextStyle(
          fontFamily: 'Georgia',
          fontSize: fontSize * 0.78,
          height: lineSpacing,
          color: _textColor,
        );
      case 'Helvetica':
        return TextStyle(
          fontFamily: 'Helvetica',
          fontSize: fontSize * 0.78,
          height: lineSpacing,
          color: _textColor,
        );
      default:
        return GoogleFonts.literata(
          fontSize: fontSize * 0.78,
          height: lineSpacing,
          color: _textColor,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: _bgColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppTheme.outlineVariant),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Mock reader header
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: _textColor.withAlpha(26), width: 1),
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.arrow_back_rounded,
                    size: 16,
                    color: _textColor.withAlpha(128),
                  ),
                  Expanded(
                    child: Text(
                      'The Name of the Wind',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: _textColor.withAlpha(179),
                      ),
                    ),
                  ),
                  Icon(
                    Icons.format_list_bulleted_rounded,
                    size: 16,
                    color: _textColor.withAlpha(128),
                  ),
                ],
              ),
            ),
            // Progress bar
            LinearProgressIndicator(
              value: 0.62,
              backgroundColor: _textColor.withAlpha(20),
              valueColor: const AlwaysStoppedAnimation(AppTheme.primary),
              minHeight: 2,
            ),
            // Content
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              padding: EdgeInsets.all(expanded ? 20 : 16),
              child: AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 250),
                style: _buildBodyStyle(),
                child: Text(
                  expanded
                      ? '"Music isn\'t something you do," old Abenthy told him one evening, his weathered hands resting on the lute\'s neck. "It\'s something you are. The notes are just the beginning — the music lives in the spaces between them."\n\nKvothe listened, watching the old man\'s fingers find the chord without effort, as if the strings were an extension of thought itself.'
                      : '"Music isn\'t something you do," old Abenthy told him. "It\'s something you are."',
                  textAlign: TextAlign.justify,
                ),
              ),
            ),
            // Footer
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(color: _textColor.withAlpha(26), width: 1),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Page 411',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 10,
                      color: _textColor.withAlpha(102),
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                  Text(
                    '2h 14m left',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 10,
                      color: _textColor.withAlpha(102),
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
