import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';
import '../../reader_screen/reader_screen.dart';

class ReadingPreferencesWidget extends StatelessWidget {
  final double fontSize;
  final double lineSpacing;
  final String fontFamily;
  final ReaderTheme readerTheme;
  final bool keepScreenOn;
  final bool pageAnimations;
  final bool showProgressBar;
  final bool autoNightMode;
  final String tapToTurn;

  final ValueChanged<double> onFontSizeChanged;
  final ValueChanged<double> onLineSpacingChanged;
  final ValueChanged<String> onFontFamilyChanged;
  final ValueChanged<ReaderTheme> onThemeChanged;
  final ValueChanged<bool> onKeepScreenOnChanged;
  final ValueChanged<bool> onPageAnimationsChanged;
  final ValueChanged<bool> onShowProgressBarChanged;
  final ValueChanged<bool> onAutoNightModeChanged;
  final ValueChanged<String> onTapToTurnChanged;

  const ReadingPreferencesWidget({
    super.key,
    required this.fontSize,
    required this.lineSpacing,
    required this.fontFamily,
    required this.readerTheme,
    required this.keepScreenOn,
    required this.pageAnimations,
    required this.showProgressBar,
    required this.autoNightMode,
    required this.tapToTurn,
    required this.onFontSizeChanged,
    required this.onLineSpacingChanged,
    required this.onFontFamilyChanged,
    required this.onThemeChanged,
    required this.onKeepScreenOnChanged,
    required this.onPageAnimationsChanged,
    required this.onShowProgressBarChanged,
    required this.onAutoNightModeChanged,
    required this.onTapToTurnChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionLabel(label: 'Reading Experience'),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppTheme.outlineVariant),
            ),
            child: Column(
              children: [
                // Theme picker
                _SettingsRow(
                  icon: Icons.palette_outlined,
                  title: 'Reading Theme',
                  child: _ThemeSelector(
                    current: readerTheme,
                    onChanged: onThemeChanged,
                  ),
                ),
                _Divider(),

                // Font family
                _SettingsRow(
                  icon: Icons.font_download_outlined,
                  title: 'Font',
                  child: _DropdownSetting(
                    value: fontFamily,
                    items: const ['Literata', 'Georgia', 'Helvetica'],
                    onChanged: onFontFamilyChanged,
                  ),
                ),
                _Divider(),

                // Font size
                _SliderRow(
                  icon: Icons.text_fields_rounded,
                  title: 'Font Size',
                  value: fontSize,
                  valueLabel: '${fontSize.round()}pt',
                  min: 12,
                  max: 26,
                  divisions: 14,
                  onChanged: onFontSizeChanged,
                ),
                _Divider(),

                // Line spacing
                _SliderRow(
                  icon: Icons.format_line_spacing_rounded,
                  title: 'Line Spacing',
                  value: lineSpacing,
                  valueLabel: '${lineSpacing.toStringAsFixed(1)}×',
                  min: 1.2,
                  max: 2.4,
                  divisions: 12,
                  onChanged: onLineSpacingChanged,
                ),
                _Divider(),

                // Keep screen on
                _ToggleRow(
                  icon: Icons.brightness_high_outlined,
                  title: 'Keep Screen On',
                  subtitle: 'Prevent screen from dimming while reading',
                  value: keepScreenOn,
                  onChanged: onKeepScreenOnChanged,
                ),
                _Divider(),

                // Page animations
                _ToggleRow(
                  icon: Icons.animation_outlined,
                  title: 'Page Turn Animation',
                  subtitle: 'Fade animation between pages',
                  value: pageAnimations,
                  onChanged: onPageAnimationsChanged,
                ),
                _Divider(),

                // Progress bar
                _ToggleRow(
                  icon: Icons.linear_scale_rounded,
                  title: 'Show Progress Bar',
                  subtitle: 'Display reading progress at top of screen',
                  value: showProgressBar,
                  onChanged: onShowProgressBarChanged,
                ),
                _Divider(),

                // Auto night mode
                _ToggleRow(
                  icon: Icons.dark_mode_outlined,
                  title: 'Auto Night Mode',
                  subtitle: 'Switch to Dark theme after 9 PM',
                  value: autoNightMode,
                  onChanged: onAutoNightModeChanged,
                ),
                _Divider(),

                // Tap to turn
                _SettingsRow(
                  icon: Icons.touch_app_outlined,
                  title: 'Tap to Turn Pages',
                  child: _DropdownSetting(
                    value: tapToTurn,
                    items: const [
                      'Tap edges',
                      'Tap right half',
                      'Volume buttons',
                      'Disabled',
                    ],
                    onChanged: onTapToTurnChanged,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Library Preferences ────────────────────────────────────────────────────

class LibraryPreferencesWidget extends StatelessWidget {
  final String sortOrder;
  final bool showCovers;
  final bool autoAddDownloads;
  final bool showReadingStats;
  final ValueChanged<String> onSortOrderChanged;
  final ValueChanged<bool> onShowCoversChanged;
  final ValueChanged<bool> onAutoAddDownloadsChanged;
  final ValueChanged<bool> onShowReadingStatsChanged;

  const LibraryPreferencesWidget({
    super.key,
    required this.sortOrder,
    required this.showCovers,
    required this.autoAddDownloads,
    required this.showReadingStats,
    required this.onSortOrderChanged,
    required this.onShowCoversChanged,
    required this.onAutoAddDownloadsChanged,
    required this.onShowReadingStatsChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionLabel(label: 'Library'),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppTheme.outlineVariant),
            ),
            child: Column(
              children: [
                _SettingsRow(
                  icon: Icons.sort_rounded,
                  title: 'Sort Books By',
                  child: _DropdownSetting(
                    value: sortOrder,
                    items: const [
                      'Last Read',
                      'Title A–Z',
                      'Author',
                      'Recently Added',
                      'Progress',
                    ],
                    onChanged: onSortOrderChanged,
                  ),
                ),
                _Divider(),
                _ToggleRow(
                  icon: Icons.image_outlined,
                  title: 'Show Book Covers',
                  subtitle: 'Display cover images in your library',
                  value: showCovers,
                  onChanged: onShowCoversChanged,
                ),
                _Divider(),
                _ToggleRow(
                  icon: Icons.folder_open_outlined,
                  title: 'Auto-Import from Downloads',
                  subtitle: 'Detect EPUB files added to Downloads folder',
                  value: autoAddDownloads,
                  onChanged: onAutoAddDownloadsChanged,
                ),
                _Divider(),
                _ToggleRow(
                  icon: Icons.bar_chart_rounded,
                  title: 'Reading Statistics',
                  subtitle: 'Show reading activity chart on home screen',
                  value: showReadingStats,
                  onChanged: onShowReadingStatsChanged,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Shared sub-widgets ─────────────────────────────────────────────────────

class _SectionLabel extends StatelessWidget {
  final String label;
  const _SectionLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label.toUpperCase(),
      style: GoogleFonts.plusJakartaSans(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        color: AppTheme.outline,
        letterSpacing: 1.0,
      ),
    );
  }
}

class _Divider extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.only(left: 56),
      child: Divider(height: 1, thickness: 1, color: AppTheme.outlineVariant),
    );
  }
}

class _SettingsRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final Widget child;

  const _SettingsRow({
    required this.icon,
    required this.title,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: AppTheme.primaryContainer,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 16, color: AppTheme.primary),
          ),
          const SizedBox(width: 12),
          Text(
            title,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppTheme.onSurface,
            ),
          ),
          const Spacer(),
          child,
        ],
      ),
    );
  }
}

class _ToggleRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _ToggleRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: AppTheme.primaryContainer,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 16, color: AppTheme.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: AppTheme.onSurface,
                  ),
                ),
                Text(
                  subtitle,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 11,
                    color: AppTheme.outline,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Switch(value: value, onChanged: onChanged),
        ],
      ),
    );
  }
}

class _SliderRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final double value;
  final String valueLabel;
  final double min;
  final double max;
  final int divisions;
  final ValueChanged<double> onChanged;

  const _SliderRow({
    required this.icon,
    required this.title,
    required this.value,
    required this.valueLabel,
    required this.min,
    required this.max,
    required this.divisions,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 8, 4),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: AppTheme.primaryContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, size: 16, color: AppTheme.primary),
              ),
              const SizedBox(width: 12),
              Text(
                title,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppTheme.onSurface,
                ),
              ),
              const Spacer(),
              Text(
                valueLabel,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.primary,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(left: 40),
            child: Slider(
              value: value,
              min: min,
              max: max,
              divisions: divisions,
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }
}

class _DropdownSetting extends StatelessWidget {
  final String value;
  final List<String> items;
  final ValueChanged<String> onChanged;

  const _DropdownSetting({
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppTheme.surfaceVariant,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.outlineVariant),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isDense: true,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: AppTheme.onSurface,
          ),
          icon: const Icon(
            Icons.expand_more_rounded,
            size: 16,
            color: AppTheme.outline,
          ),
          dropdownColor: AppTheme.surface,
          items: items
              .map((item) => DropdownMenuItem(value: item, child: Text(item)))
              .toList(),
          onChanged: (v) {
            if (v != null) onChanged(v);
          },
        ),
      ),
    );
  }
}

class _ThemeSelector extends StatelessWidget {
  final ReaderTheme current;
  final ValueChanged<ReaderTheme> onChanged;

  const _ThemeSelector({required this.current, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: ReaderTheme.values.map((theme) {
        final isSelected = theme == current;
        final bg = _bgForTheme(theme);
        return GestureDetector(
          onTap: () => onChanged(theme),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 24,
            height: 24,
            margin: const EdgeInsets.only(left: 6),
            decoration: BoxDecoration(
              color: bg,
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected ? AppTheme.primary : AppTheme.outlineVariant,
                width: isSelected ? 2 : 1,
              ),
            ),
            child: isSelected
                ? const Icon(
                    Icons.check_rounded,
                    size: 12,
                    color: AppTheme.primary,
                  )
                : null,
          ),
        );
      }).toList(),
    );
  }

  Color _bgForTheme(ReaderTheme theme) {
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
}
