import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';
import '../reader_screen.dart';

class ReaderSettingsSheet extends StatefulWidget {
  final double fontSize;
  final double lineSpacing;
  final String fontFamily;
  final ReaderTheme readerTheme;
  final ValueChanged<double> onFontSizeChanged;
  final ValueChanged<double> onLineSpacingChanged;
  final ValueChanged<String> onFontFamilyChanged;
  final ValueChanged<ReaderTheme> onThemeChanged;

  const ReaderSettingsSheet({
    super.key,
    required this.fontSize,
    required this.lineSpacing,
    required this.fontFamily,
    required this.readerTheme,
    required this.onFontSizeChanged,
    required this.onLineSpacingChanged,
    required this.onFontFamilyChanged,
    required this.onThemeChanged,
  });

  @override
  State<ReaderSettingsSheet> createState() => _ReaderSettingsSheetState();
}

class _ReaderSettingsSheetState extends State<ReaderSettingsSheet> {
  late double _fontSize;
  late double _lineSpacing;
  late String _fontFamily;
  late ReaderTheme _readerTheme;

  final List<String> _fonts = ['Literata', 'Georgia', 'Helvetica'];

  @override
  void initState() {
    super.initState();
    _fontSize = widget.fontSize;
    _lineSpacing = widget.lineSpacing;
    _fontFamily = widget.fontFamily;
    _readerTheme = widget.readerTheme;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppTheme.outlineVariant),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 12),
          Container(
            width: 36,
            height: 4,
            decoration: BoxDecoration(
              color: AppTheme.outlineVariant,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Text(
                  'Reading Settings',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.onSurface,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Reading Theme
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'THEME',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.outline,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: ReaderTheme.values.map((theme) {
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: _ThemeOption(
                          theme: theme,
                          isSelected: _readerTheme == theme,
                          onTap: () {
                            setState(() => _readerTheme = theme);
                            widget.onThemeChanged(theme);
                          },
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Font Family
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'FONT',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.outline,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: _fonts.map((font) {
                    final isSelected = _fontFamily == font;
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: GestureDetector(
                          onTap: () {
                            setState(() => _fontFamily = font);
                            widget.onFontFamilyChanged(font);
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppTheme.primaryContainer
                                  : AppTheme.surface,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: isSelected
                                    ? AppTheme.primary.withAlpha(102)
                                    : AppTheme.outlineVariant,
                              ),
                            ),
                            child: Text(
                              font,
                              style: TextStyle(
                                fontFamily: font == 'Literata'
                                    ? 'Literata'
                                    : font,
                                fontSize: 13,
                                fontWeight: isSelected
                                    ? FontWeight.w600
                                    : FontWeight.w400,
                                color: isSelected
                                    ? AppTheme.primary
                                    : AppTheme.onSurface,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Font Size
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Text(
                  'SIZE',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.outline,
                    letterSpacing: 1.2,
                  ),
                ),
                const Spacer(),
                Text(
                  '${_fontSize.round()}pt',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.primary,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                const Icon(
                  Icons.text_fields_rounded,
                  size: 16,
                  color: AppTheme.outline,
                ),
                Expanded(
                  child: Slider(
                    value: _fontSize,
                    min: 12,
                    max: 26,
                    divisions: 14,
                    onChanged: (v) {
                      setState(() => _fontSize = v);
                      widget.onFontSizeChanged(v);
                    },
                  ),
                ),
                const Icon(
                  Icons.text_fields_rounded,
                  size: 22,
                  color: AppTheme.outline,
                ),
              ],
            ),
          ),

          // Line Spacing
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Text(
                  'SPACING',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.outline,
                    letterSpacing: 1.2,
                  ),
                ),
                const Spacer(),
                Text(
                  '${_lineSpacing.toStringAsFixed(1)}×',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.primary,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                const Icon(
                  Icons.density_small_rounded,
                  size: 16,
                  color: AppTheme.outline,
                ),
                Expanded(
                  child: Slider(
                    value: _lineSpacing,
                    min: 1.2,
                    max: 2.4,
                    divisions: 12,
                    onChanged: (v) {
                      setState(() => _lineSpacing = v);
                      widget.onLineSpacingChanged(v);
                    },
                  ),
                ),
                const Icon(
                  Icons.density_large_rounded,
                  size: 20,
                  color: AppTheme.outline,
                ),
              ],
            ),
          ),

          // Live preview
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.surfaceVariant,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppTheme.outlineVariant),
              ),
              child: Text(
                '"Music isn\'t something you do," old Abenthy told him. "It\'s something you are."',
                style: GoogleFonts.literata(
                  fontSize: _fontSize * 0.85,
                  height: _lineSpacing,
                  color: AppTheme.onSurface,
                  fontStyle: FontStyle.italic,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ThemeOption extends StatelessWidget {
  final ReaderTheme theme;
  final bool isSelected;
  final VoidCallback onTap;

  const _ThemeOption({
    required this.theme,
    required this.isSelected,
    required this.onTap,
  });

  String get _label {
    switch (theme) {
      case ReaderTheme.light:
        return 'Light';
      case ReaderTheme.sepia:
        return 'Sepia';
      case ReaderTheme.dark:
        return 'Dark';
      case ReaderTheme.amoled:
        return 'AMOLED';
    }
  }

  Color get _bg {
    switch (theme) {
      case ReaderTheme.light:
        return const Color(0xFFFFFEF9);
      case ReaderTheme.sepia:
        return const Color(0xFFF4ECD8);
      case ReaderTheme.dark:
        return const Color(0xFF1A1814);
      case ReaderTheme.amoled:
        return const Color(0xFF000000);
    }
  }

  Color get _textC {
    switch (theme) {
      case ReaderTheme.light:
        return const Color(0xFF1C1B1A);
      case ReaderTheme.sepia:
        return const Color(0xFF3D2B1F);
      case ReaderTheme.dark:
        return const Color(0xFFE8E0D0);
      case ReaderTheme.amoled:
        return const Color(0xFFCCCCCC);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
        decoration: BoxDecoration(
          color: _bg,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? AppTheme.primary : AppTheme.outlineVariant,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Text(
              'Aa',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: _textC,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              _label,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 9,
                fontWeight: FontWeight.w500,
                color: _textC.withAlpha(179),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
