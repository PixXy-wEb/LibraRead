import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/custom_image_widget.dart';
import '../../../widgets/status_badge_widget.dart';
import '../../../widgets/empty_state_widget.dart';
import '../library_screen.dart';

class BookGridWidget extends StatefulWidget {
  final List<BookData> books;
  final bool isGridView;
  final int crossAxisCount;
  final ValueChanged<BookData> onBookTap;

  const BookGridWidget({
    super.key,
    required this.books,
    required this.isGridView,
    this.crossAxisCount = 2,
    required this.onBookTap,
  });

  @override
  State<BookGridWidget> createState() => _BookGridWidgetState();
}

class _BookGridWidgetState extends State<BookGridWidget> {
  @override
  Widget build(BuildContext context) {
    if (widget.books.isEmpty) {
      return SliverToBoxAdapter(
        child: EmptyStateWidget(
          icon: Icons.library_books_outlined,
          title: 'No books here yet',
          message:
              'Import your EPUB files to start building your personal library.',
          actionLabel: 'Import Book',
          onAction: () {},
        ),
      );
    }

    if (!widget.isGridView) {
      return SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        sliver: SliverList(
          delegate: SliverChildBuilderDelegate((context, index) {
            return _AnimatedBookListItem(
              book: widget.books[index],
              index: index,
              onTap: () => widget.onBookTap(widget.books[index]),
            );
          }, childCount: widget.books.length),
        ),
      );
    }

    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: SliverGrid(
        delegate: SliverChildBuilderDelegate((context, index) {
          return _AnimatedBookCard(
            book: widget.books[index],
            index: index,
            onTap: () => widget.onBookTap(widget.books[index]),
          );
        }, childCount: widget.books.length),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: widget.crossAxisCount,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.56,
        ),
      ),
    );
  }
}

// ── Animated Grid Card ─────────────────────────────────────────────────────

class _AnimatedBookCard extends StatefulWidget {
  final BookData book;
  final int index;
  final VoidCallback onTap;

  const _AnimatedBookCard({
    required this.book,
    required this.index,
    required this.onTap,
  });

  @override
  State<_AnimatedBookCard> createState() => _AnimatedBookCardState();
}

class _AnimatedBookCardState extends State<_AnimatedBookCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    );
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));

    Future.delayed(Duration(milliseconds: widget.index * 60), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: _BookCard(book: widget.book, onTap: widget.onTap),
      ),
    );
  }
}

class _BookCard extends StatelessWidget {
  final BookData book;
  final VoidCallback onTap;

  const _BookCard({required this.book, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppTheme.outlineVariant),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Cover image
            Expanded(
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.vertical(
                      top: Radius.circular(11),
                    ),
                    child: Hero(
                      tag: 'book-cover-${book.id}-grid',
                      child: CustomImageWidget(
                        imageUrl: book.coverUrl,
                        width: double.infinity,
                        height: double.infinity,
                        fit: BoxFit.cover,
                        semanticLabel: book.coverSemanticLabel,
                      ),
                    ),
                  ),
                  // Status badge overlay
                  Positioned(
                    top: 8,
                    left: 8,
                    child: StatusBadgeWidget(
                      status: book.status,
                      compact: true,
                    ),
                  ),
                  // Progress overlay at bottom of image
                  if (book.status == BookStatus.reading)
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: SizedBox(
                        height: 3,
                        child: LinearProgressIndicator(
                          value: book.progress,
                          backgroundColor: Colors.black.withAlpha(51),
                          valueColor: const AlwaysStoppedAnimation(
                            AppTheme.primary,
                          ),
                          minHeight: 3,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            // Book info
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    book.title,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.onSurface,
                      height: 1.3,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 3),
                  Text(
                    book.author,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 10,
                      color: AppTheme.outline,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.surfaceVariant,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          book.genre,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.outline,
                          ),
                        ),
                      ),
                      if (book.status == BookStatus.reading)
                        Text(
                          book.progressPercent,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.primary,
                          ),
                        ),
                    ],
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

// ── List Item ──────────────────────────────────────────────────────────────

class _AnimatedBookListItem extends StatefulWidget {
  final BookData book;
  final int index;
  final VoidCallback onTap;

  const _AnimatedBookListItem({
    required this.book,
    required this.index,
    required this.onTap,
  });

  @override
  State<_AnimatedBookListItem> createState() => _AnimatedBookListItemState();
}

class _AnimatedBookListItemState extends State<_AnimatedBookListItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeOut);
    _slide = Tween<Offset>(
      begin: const Offset(0.04, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic));
    Future.delayed(Duration(milliseconds: widget.index * 50), () {
      if (mounted) _ctrl.forward();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(
        position: _slide,
        child: _BookListItem(book: widget.book, onTap: widget.onTap),
      ),
    );
  }
}

class _BookListItem extends StatelessWidget {
  final BookData book;
  final VoidCallback onTap;

  const _BookListItem({required this.book, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.outlineVariant),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          splashColor: AppTheme.primaryMuted,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: CustomImageWidget(
                    imageUrl: book.coverUrl,
                    width: 52,
                    height: 72,
                    fit: BoxFit.cover,
                    semanticLabel: book.coverSemanticLabel,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              book.title,
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.onSurface,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 8),
                          StatusBadgeWidget(status: book.status),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Text(
                        book.author,
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          color: AppTheme.outline,
                        ),
                      ),
                      const SizedBox(height: 8),
                      if (book.status == BookStatus.reading) ...[
                        ClipRRect(
                          borderRadius: BorderRadius.circular(3),
                          child: LinearProgressIndicator(
                            value: book.progress,
                            backgroundColor: AppTheme.primary.withAlpha(31),
                            valueColor: const AlwaysStoppedAnimation(
                              AppTheme.primary,
                            ),
                            minHeight: 4,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '${book.currentPage} of ${book.totalPages} pages',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 11,
                                color: AppTheme.outline,
                              ),
                            ),
                            Text(
                              book.etaString,
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: AppTheme.primary,
                              ),
                            ),
                          ],
                        ),
                      ] else ...[
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: AppTheme.surfaceVariant,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                book.genre,
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: AppTheme.outline,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '${book.totalPages} pages',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 11,
                                color: AppTheme.outline,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(
                  Icons.chevron_right_rounded,
                  color: AppTheme.outline,
                  size: 18,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
