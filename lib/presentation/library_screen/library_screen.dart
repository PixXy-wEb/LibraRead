import '../../core/app_export.dart';
import '../../services/epub_import_service.dart';
import './widgets/book_grid_widget.dart';
import './widgets/continue_reading_widget.dart';
import './widgets/library_filter_widget.dart';
import './widgets/reading_stats_widget.dart';

// TODO: Replace with Riverpod/Bloc for production state management

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen>
    with TickerProviderStateMixin {
  int _navIndex = 0;
  String _activeFilter = 'All';
  bool _isLoading = true;
  bool _isGridView = true;
  final ScrollController _scrollController = ScrollController();
  bool _showFloatingBar = false;
  late AnimationController _fabController;
  late Animation<double> _fabAnimation;

  final List<String> _filters = ['All', 'Reading', 'Finished', 'Unread'];

  // TODO: Replace with Riverpod/Bloc for production state management
  late List<Map<String, dynamic>> _allBookMaps;
  late List<BookData> _books;
  late List<BookData> _filteredBooks;

  final List<Map<String, dynamic>> _bookMaps = [
    {
      'id': 'b1',
      'title': 'The Name of the Wind',
      'author': 'Patrick Rothfuss',
      'coverUrl':
          'https://img.rocket.new/generatedImages/rocket_gen_img_1d20c3258-1772220851114.png',
      'coverSemanticLabel':
          'Dark atmospheric book cover with amber candlelight on a wooden table',
      'progress': 0.62,
      'totalPages': 662,
      'currentPage': 410,
      'status': 'reading',
      'genre': 'Fantasy',
      'filePath': '/books/name_of_the_wind.epub',
      'lastReadAt': '2026-03-24',
      'estimatedMinutesLeft': 134,
    },
    {
      'id': 'b2',
      'title': 'Dune',
      'author': 'Frank Herbert',
      'coverUrl':
          'https://images.unsplash.com/photo-1654481863139-50c23023a8cd',
      'coverSemanticLabel':
          'Desert sand dunes at golden hour with deep orange sky',
      'progress': 1.0,
      'totalPages': 412,
      'currentPage': 412,
      'status': 'finished',
      'genre': 'Sci-Fi',
      'filePath': '/books/dune.epub',
      'lastReadAt': '2026-03-18',
      'estimatedMinutesLeft': 0,
    },
    {
      'id': 'b3',
      'title': 'Sapiens',
      'author': 'Yuval Noah Harari',
      'coverUrl':
          'https://images.unsplash.com/photo-1721142098560-6750e509fda1',
      'coverSemanticLabel':
          'Ancient cave painting silhouettes on textured stone wall',
      'progress': 0.28,
      'totalPages': 443,
      'currentPage': 124,
      'status': 'reading',
      'genre': 'History',
      'filePath': '/books/sapiens.epub',
      'lastReadAt': '2026-03-22',
      'estimatedMinutesLeft': 287,
    },
    {
      'id': 'b4',
      'title': 'Project Hail Mary',
      'author': 'Andy Weir',
      'coverUrl':
          'https://images.unsplash.com/photo-1693730258250-84efaf4f7e13',
      'coverSemanticLabel':
          'Deep space view with bright star field and blue nebula',
      'progress': 0.0,
      'totalPages': 476,
      'currentPage': 0,
      'status': 'unread',
      'genre': 'Sci-Fi',
      'filePath': '/books/project_hail_mary.epub',
      'lastReadAt': null,
      'estimatedMinutesLeft': 570,
    },
    {
      'id': 'b5',
      'title': 'Educated',
      'author': 'Tara Westover',
      'coverUrl':
          'https://img.rocket.new/generatedImages/rocket_gen_img_1bddb26c3-1772191838728.png',
      'coverSemanticLabel':
          'Open book with reading glasses on a wooden desk in warm light',
      'progress': 1.0,
      'totalPages': 352,
      'currentPage': 352,
      'status': 'finished',
      'genre': 'Memoir',
      'filePath': '/books/educated.epub',
      'lastReadAt': '2026-03-10',
      'estimatedMinutesLeft': 0,
    },
    {
      'id': 'b6',
      'title': 'The Midnight Library',
      'author': 'Matt Haig',
      'coverUrl':
          'https://images.unsplash.com/photo-1604011483213-7b9f65aeff68',
      'coverSemanticLabel':
          'Dark library corridor with glowing book spines in blue-green light',
      'progress': 0.0,
      'totalPages': 304,
      'currentPage': 0,
      'status': 'unread',
      'genre': 'Fiction',
      'filePath': '/books/midnight_library.epub',
      'lastReadAt': null,
      'estimatedMinutesLeft': 365,
    },
    {
      'id': 'b7',
      'title': 'Atomic Habits',
      'author': 'James Clear',
      'coverUrl':
          'https://img.rocket.new/generatedImages/rocket_gen_img_1938f8722-1772070215205.png',
      'coverSemanticLabel':
          'Minimalist notebook with pen on clean white desk with morning light',
      'progress': 0.45,
      'totalPages': 320,
      'currentPage': 144,
      'status': 'reading',
      'genre': 'Self-Help',
      'filePath': '/books/atomic_habits.epub',
      'lastReadAt': '2026-03-23',
      'estimatedMinutesLeft': 176,
    },
    {
      'id': 'b8',
      'title': 'The Great Gatsby',
      'author': 'F. Scott Fitzgerald',
      'coverUrl':
          'https://img.rocket.new/generatedImages/rocket_gen_img_13be2f3ff-1773518705518.png',
      'coverSemanticLabel':
          'Vintage 1920s party scene with golden lights and art deco styling',
      'progress': 0.0,
      'totalPages': 180,
      'currentPage': 0,
      'status': 'unread',
      'genre': 'Classic',
      'filePath': '/books/great_gatsby.epub',
      'lastReadAt': null,
      'estimatedMinutesLeft': 216,
    },
  ];

  @override
  void initState() {
    super.initState();
    _fabController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _fabAnimation = CurvedAnimation(
      parent: _fabController,
      curve: Curves.easeOutBack,
    );
    _scrollController.addListener(_onScroll);
    // TODO: Replace with Riverpod/Bloc for production state management
    _books = _bookMaps.map(BookData.fromMap).toList();
    _filteredBooks = List.from(_books);
    Future.delayed(const Duration(milliseconds: 800), () {
      if (mounted) {
        setState(() => _isLoading = false);
        _fabController.forward();
      }
    });
  }

  void _onScroll() {
    final show = _scrollController.offset > 80;
    if (show != _showFloatingBar) {
      setState(() => _showFloatingBar = show);
    }
  }

  @override
  void dispose() {
    _fabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onFilterChanged(String filter) {
    // TODO: Replace with Riverpod/Bloc for production state management
    setState(() {
      _activeFilter = filter;
      if (filter == 'All') {
        _filteredBooks = List.from(_books);
      } else {
        _filteredBooks = _books
            .where((b) => b.status.name.toLowerCase() == filter.toLowerCase())
            .toList();
      }
    });
  }

  void _onNavTap(int index) {
    // TODO: Replace with Riverpod/Bloc for production state management
    setState(() => _navIndex = index);
    switch (index) {
      case 0:
        Navigator.pushNamedAndRemoveUntil(
          context,
          AppRoutes.libraryScreen,
          (r) => false,
        );
        break;
      case 1:
        Navigator.pushNamed(context, AppRoutes.readerScreen);
        break;
      case 2:
        Navigator.pushNamed(context, AppRoutes.settingsScreen);
        break;
    }
  }

  BookData? get _currentlyReading {
    try {
      return _books.firstWhere((b) => b.status == BookStatus.reading);
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width >= 600;

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: isTablet ? _buildTabletLayout() : _buildPhoneLayout(),
      bottomNavigationBar: isTablet
          ? null
          : AppNavigation(currentIndex: _navIndex, onTap: _onNavTap),
      floatingActionButton: ScaleTransition(
        scale: _fabAnimation,
        child: FloatingActionButton.extended(
          onPressed: _showImportBottomSheet,
          backgroundColor: AppTheme.primary,
          foregroundColor: Colors.white,
          elevation: 2,
          icon: const Icon(Icons.add_rounded, size: 20),
          label: Text(
            'Import Book',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPhoneLayout() {
    return SafeArea(
      bottom: false,
      child: _isLoading
          ? const LibrarySkeletonWidget()
          : CustomScrollView(
              controller: _scrollController,
              slivers: [
                _buildSliverAppBar(),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (_currentlyReading != null) ...[
                          ContinueReadingWidget(
                            book: _currentlyReading!,
                            onTap: () => Navigator.pushNamed(
                              context,
                              AppRoutes.readerScreen,
                              arguments: _currentlyReading,
                            ),
                          ),
                          const SizedBox(height: 20),
                        ],
                        ReadingStatsWidget(books: _books),
                        const SizedBox(height: 20),
                        LibraryFilterWidget(
                          filters: _filters,
                          activeFilter: _activeFilter,
                          books: _books,
                          onFilterChanged: _onFilterChanged,
                          isGridView: _isGridView,
                          onViewToggle: () =>
                              setState(() => _isGridView = !_isGridView),
                        ),
                        const SizedBox(height: 12),
                      ],
                    ),
                  ),
                ),
                BookGridWidget(
                  books: _filteredBooks,
                  isGridView: _isGridView,
                  onBookTap: (book) => Navigator.pushNamed(
                    context,
                    AppRoutes.readerScreen,
                    arguments: book,
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 100)),
              ],
            ),
    );
  }

  Widget _buildTabletLayout() {
    return SafeArea(
      child: Row(
        children: [
          AppNavigationRail(currentIndex: _navIndex, onTap: _onNavTap),
          Expanded(
            child: _isLoading
                ? const LibrarySkeletonWidget()
                : Row(
                    children: [
                      Expanded(
                        flex: 3,
                        child: CustomScrollView(
                          controller: _scrollController,
                          slivers: [
                            _buildSliverAppBar(),
                            SliverPadding(
                              padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                              sliver: SliverToBoxAdapter(
                                child: Column(
                                  children: [
                                    LibraryFilterWidget(
                                      filters: _filters,
                                      activeFilter: _activeFilter,
                                      books: _books,
                                      onFilterChanged: _onFilterChanged,
                                      isGridView: _isGridView,
                                      onViewToggle: () => setState(
                                        () => _isGridView = !_isGridView,
                                      ),
                                    ),
                                    const SizedBox(height: 12),
                                  ],
                                ),
                              ),
                            ),
                            BookGridWidget(
                              books: _filteredBooks,
                              isGridView: _isGridView,
                              crossAxisCount: 3,
                              onBookTap: (book) => Navigator.pushNamed(
                                context,
                                AppRoutes.readerScreen,
                                arguments: book,
                              ),
                            ),
                            const SliverToBoxAdapter(
                              child: SizedBox(height: 80),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        width: 260,
                        decoration: const BoxDecoration(
                          border: Border(
                            left: BorderSide(color: AppTheme.outlineVariant),
                          ),
                        ),
                        child: _buildTabletSidebar(),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabletSidebar() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 8),
          if (_currentlyReading != null)
            ContinueReadingWidget(
              book: _currentlyReading!,
              compact: true,
              onTap: () => Navigator.pushNamed(
                context,
                AppRoutes.readerScreen,
                arguments: _currentlyReading,
              ),
            ),
          const SizedBox(height: 20),
          ReadingStatsWidget(books: _books),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar() {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppTheme.primaryContainer,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.auto_stories_rounded,
                color: AppTheme.primary,
                size: 20,
              ),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'LibraRead',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.onSurface,
                  ),
                ),
                Text(
                  _getGreeting(),
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 11,
                    color: AppTheme.outline,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
            const Spacer(),
            IconButton(
              onPressed: _showSearchOverlay,
              icon: const Icon(Icons.search_rounded),
              color: AppTheme.onSurface,
              iconSize: 22,
              style: IconButton.styleFrom(
                backgroundColor: AppTheme.surface,
                side: const BorderSide(color: AppTheme.outlineVariant),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: const EdgeInsets.all(8),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    final readingBooks = _books
        .where((b) => b.status == BookStatus.reading)
        .length;
    if (readingBooks > 0) return '$readingBooks books in progress';
    if (hour < 12) return 'Good morning, reader';
    if (hour < 18) return 'Good afternoon, reader';
    return 'Good evening, reader';
  }

  void _showImportBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _ImportBottomSheet(
        onImport: (source) {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Importing from $source...',
                style: GoogleFonts.plusJakartaSans(fontSize: 13),
              ),
              backgroundColor: AppTheme.primary,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          );
        },
        onImportFromDevice: _importEpubFromDevice,
      ),
    );
  }

  /// Opens the native file picker, imports the selected ePub, and adds it
  /// to the library list + persists it.
  Future<void> _importEpubFromDevice() async {
    Navigator.pop(context); // close bottom sheet first

    // Show a loading indicator while picking
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const SizedBox(
              width: 16,
              height: 16,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 12),
            Text(
              'Opening file picker…',
              style: GoogleFonts.plusJakartaSans(fontSize: 13),
            ),
          ],
        ),
        backgroundColor: AppTheme.primary,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );

    final result = await EpubImportService.pickEpubFile();

    if (!mounted) return;
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    if (result == null) {
      // User cancelled — no feedback needed
      return;
    }

    final bookMap = EpubImportService.buildBookMap(result);
    await EpubImportService.saveImportedBook(bookMap);

    if (!mounted) return;
    final newBook = BookData.fromMap(bookMap);
    setState(() {
      _books.add(newBook);
      _onFilterChanged(_activeFilter);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(
              Icons.check_circle_rounded,
              color: Colors.white,
              size: 18,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                '"${result.title}" added to your library!',
                style: GoogleFonts.plusJakartaSans(fontSize: 13),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        backgroundColor: AppTheme.primary,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void _showSearchOverlay() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _SearchBottomSheet(books: _books),
    );
  }
}

// ── Import Bottom Sheet ────────────────────────────────────────────────────

class _ImportBottomSheet extends StatelessWidget {
  final ValueChanged<String> onImport;
  final VoidCallback onImportFromDevice;

  const _ImportBottomSheet({
    required this.onImport,
    required this.onImportFromDevice,
  });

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
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Text(
                  'Import EPUB',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.onSurface,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'Choose where to import your EPUB file from',
              style: GoogleFonts.plusJakartaSans(
                fontSize: 13,
                color: AppTheme.outline,
              ),
            ),
          ),
          const SizedBox(height: 20),
          _ImportOption(
            icon: Icons.folder_open_rounded,
            title: 'Files / Storage',
            subtitle: 'Browse your device storage for .epub files',
            onTap: onImportFromDevice,
          ),
          _ImportOption(
            icon: Icons.cloud_download_outlined,
            title: 'Cloud Storage',
            subtitle: 'Google Drive, Dropbox, iCloud',
            onTap: () => onImport('cloud storage'),
          ),
          _ImportOption(
            icon: Icons.link_rounded,
            title: 'URL / Link',
            subtitle: 'Import from a direct download link',
            onTap: () => onImport('URL'),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

class _ImportOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _ImportOption({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        splashColor: AppTheme.primaryMuted,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppTheme.primaryContainer,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: AppTheme.primary, size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 12,
                        color: AppTheme.outline,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right_rounded,
                color: AppTheme.outline,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Search Bottom Sheet ────────────────────────────────────────────────────

class _SearchBottomSheet extends StatefulWidget {
  final List<BookData> books;

  const _SearchBottomSheet({required this.books});

  @override
  State<_SearchBottomSheet> createState() => _SearchBottomSheetState();
}

class _SearchBottomSheetState extends State<_SearchBottomSheet> {
  final TextEditingController _controller = TextEditingController();
  List<BookData> _results = [];

  @override
  void initState() {
    super.initState();
    _results = widget.books;
    _controller.addListener(_onSearch);
  }

  void _onSearch() {
    final q = _controller.text.toLowerCase();
    // TODO: Replace with Riverpod/Bloc for production state management
    setState(() {
      _results = widget.books
          .where(
            (b) =>
                b.title.toLowerCase().contains(q) ||
                b.author.toLowerCase().contains(q) ||
                b.genre.toLowerCase().contains(q),
          )
          .toList();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (_, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: AppTheme.surface,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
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
              Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  controller: _controller,
                  autofocus: true,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 15,
                    color: AppTheme.onSurface,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Search by title, author, or genre…',
                    hintStyle: GoogleFonts.plusJakartaSans(
                      fontSize: 15,
                      color: AppTheme.outline,
                    ),
                    prefixIcon: const Icon(
                      Icons.search_rounded,
                      color: AppTheme.outline,
                    ),
                    filled: true,
                    fillColor: AppTheme.surfaceVariant,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 16,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: _results.isEmpty
                    ? EmptyStateWidget(
                        icon: Icons.search_off_rounded,
                        title: 'No books found',
                        message: 'Try a different title, author, or genre.',
                      )
                    : ListView.builder(
                        controller: scrollController,
                        itemCount: _results.length,
                        itemBuilder: (_, i) {
                          final book = _results[i];
                          return _SearchResultItem(
                            book: book,
                            onTap: () {
                              Navigator.pop(context);
                              Navigator.pushNamed(
                                context,
                                AppRoutes.readerScreen,
                                arguments: book,
                              );
                            },
                          );
                        },
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SearchResultItem extends StatelessWidget {
  final BookData book;
  final VoidCallback onTap;

  const _SearchResultItem({required this.book, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        splashColor: AppTheme.primaryMuted,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: CustomImageWidget(
                  imageUrl: book.coverUrl,
                  width: 44,
                  height: 60,
                  fit: BoxFit.cover,
                  semanticLabel: book.coverSemanticLabel,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      book.title,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppTheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      book.author,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 12,
                        color: AppTheme.outline,
                      ),
                    ),
                    const SizedBox(height: 4),
                    StatusBadgeWidget(status: book.status),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Book Data Model ────────────────────────────────────────────────────────

class BookData {
  final String id;
  final String title;
  final String author;
  final String coverUrl;
  final String coverSemanticLabel;
  final double progress;
  final int totalPages;
  final int currentPage;
  final BookStatus status;
  final String genre;
  final String filePath;
  final String? lastReadAt;
  final int estimatedMinutesLeft;

  const BookData({
    required this.id,
    required this.title,
    required this.author,
    required this.coverUrl,
    required this.coverSemanticLabel,
    required this.progress,
    required this.totalPages,
    required this.currentPage,
    required this.status,
    required this.genre,
    required this.filePath,
    this.lastReadAt,
    required this.estimatedMinutesLeft,
  });

  factory BookData.fromMap(Map<String, dynamic> map) {
    return BookData(
      id: map['id'] as String,
      title: map['title'] as String,
      author: map['author'] as String,
      coverUrl: map['coverUrl'] as String,
      coverSemanticLabel: map['coverSemanticLabel'] as String,
      progress: (map['progress'] as num).toDouble(),
      totalPages: map['totalPages'] as int,
      currentPage: map['currentPage'] as int,
      status: _statusFromString(map['status'] as String),
      genre: map['genre'] as String,
      filePath: map['filePath'] as String,
      lastReadAt: map['lastReadAt'] as String?,
      estimatedMinutesLeft: map['estimatedMinutesLeft'] as int,
    );
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'author': author,
    'coverUrl': coverUrl,
    'coverSemanticLabel': coverSemanticLabel,
    'progress': progress,
    'totalPages': totalPages,
    'currentPage': currentPage,
    'status': status.name,
    'genre': genre,
    'filePath': filePath,
    'lastReadAt': lastReadAt,
    'estimatedMinutesLeft': estimatedMinutesLeft,
  };

  static BookStatus _statusFromString(String v) {
    switch (v) {
      case 'reading':
        return BookStatus.reading;
      case 'finished':
        return BookStatus.finished;
      default:
        return BookStatus.unread;
    }
  }

  String get progressPercent => '${(progress * 100).round()}%';

  String get etaString {
    if (estimatedMinutesLeft == 0) return 'Finished';
    if (estimatedMinutesLeft < 60) return '${estimatedMinutesLeft}m left';
    final h = estimatedMinutesLeft ~/ 60;
    final m = estimatedMinutesLeft % 60;
    return m == 0 ? '${h}h left' : '${h}h ${m}m left';
  }
}