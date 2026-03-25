import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';
import '../library_screen.dart';

class LibraryFilterWidget extends StatelessWidget {
  final List<String> filters;
  final String activeFilter;
  final List<BookData> books;
  final ValueChanged<String> onFilterChanged;
  final bool isGridView;
  final VoidCallback onViewToggle;

  const LibraryFilterWidget({
    super.key,
    required this.filters,
    required this.activeFilter,
    required this.books,
    required this.onFilterChanged,
    required this.isGridView,
    required this.onViewToggle,
  });

  int _countForFilter(String filter) {
    if (filter == 'All') return books.length;
    return books
        .where((b) => b.status.name.toLowerCase() == filter.toLowerCase())
        .length;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: filters.map((filter) {
                final isActive = filter == activeFilter;
                final count = _countForFilter(filter);
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: GestureDetector(
                    onTap: () => onFilterChanged(filter),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeOutCubic,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: isActive
                            ? AppTheme.primaryContainer
                            : AppTheme.surface,
                        borderRadius: BorderRadius.circular(100),
                        border: Border.all(
                          color: isActive
                              ? AppTheme.primary.withAlpha(77)
                              : AppTheme.outlineVariant,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            filter,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 12,
                              fontWeight: isActive
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                              color: isActive
                                  ? AppTheme.primary
                                  : AppTheme.outline,
                            ),
                          ),
                          const SizedBox(width: 5),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 5,
                              vertical: 1,
                            ),
                            decoration: BoxDecoration(
                              color: isActive
                                  ? AppTheme.primary.withAlpha(38)
                                  : AppTheme.surfaceVariant,
                              borderRadius: BorderRadius.circular(100),
                            ),
                            child: Text(
                              '$count',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: isActive
                                    ? AppTheme.primary
                                    : AppTheme.outline,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
        const SizedBox(width: 8),
        GestureDetector(
          onTap: onViewToggle,
          child: Container(
            width: 36,
            height: 34,
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppTheme.outlineVariant),
            ),
            child: Icon(
              isGridView ? Icons.view_list_rounded : Icons.grid_view_rounded,
              color: AppTheme.outline,
              size: 18,
            ),
          ),
        ),
      ],
    );
  }
}
