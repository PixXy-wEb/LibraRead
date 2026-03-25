import 'package:flutter/services.dart';

import '../../core/app_export.dart';
import '../library_screen/library_screen.dart';
import './widgets/reader_bottom_bar_widget.dart';
import './widgets/reader_content_widget.dart';
import './widgets/reader_settings_sheet_widget.dart';
import './widgets/reader_top_bar_widget.dart';
import './widgets/table_of_contents_widget.dart';

// TODO: Replace with Riverpod/Bloc for production state management

class ReaderScreen extends StatefulWidget {
  const ReaderScreen({super.key});

  @override
  State<ReaderScreen> createState() => _ReaderScreenState();
}

class _ReaderScreenState extends State<ReaderScreen>
    with TickerProviderStateMixin {
  bool _barsVisible = false;
  double _fontSize = 17.0;
  double _lineSpacing = 1.7;
  String _fontFamily = 'Literata';
  ReaderTheme _readerTheme = ReaderTheme.light;
  int _currentPage = 0;
  int _totalPages = 0;
  int _navIndex = 1;
  bool _isTocVisible = false;

  late AnimationController _barsController;
  late Animation<double> _barsAnimation;
  late AnimationController _tocController;
  late Animation<Offset> _tocSlide;

  BookData? _book;

  // Mock chapters
  final List<Map<String, dynamic>> _chapterMaps = [
    {
      'index': 0,
      'title': 'Chapter 1: A Silence of Three Parts',
      'startPage': 0,
      'wordCount': 4200,
    },
    {
      'index': 1,
      'title': 'Chapter 2: A Beautiful Game',
      'startPage': 22,
      'wordCount': 3800,
    },
    {
      'index': 2,
      'title': 'Chapter 3: Wood and Word',
      'startPage': 42,
      'wordCount': 5100,
    },
    {
      'index': 3,
      'title': 'Chapter 4: Binding and Mending',
      'startPage': 69,
      'wordCount': 4600,
    },
    {
      'index': 4,
      'title': 'Chapter 5: Admissions',
      'startPage': 93,
      'wordCount': 3900,
    },
  ];

  late List<ChapterData> _chapters;
  int _currentChapterIndex = 0;

  @override
  void initState() {
    super.initState();
    _barsController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 250),
    );
    _barsAnimation = CurvedAnimation(
      parent: _barsController,
      curve: Curves.easeOutCubic,
    );
    _tocController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _tocSlide = Tween<Offset>(begin: const Offset(-1.0, 0), end: Offset.zero)
        .animate(
          CurvedAnimation(parent: _tocController, curve: Curves.easeOutCubic),
        );

    // TODO: Replace with Riverpod/Bloc for production state management
    _chapters = _chapterMaps.map(ChapterData.fromMap).toList();
    _totalPages = 180;
    _currentPage = 0;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is BookData) {
      // TODO: Replace with Riverpod/Bloc for production state management
      setState(() {
        _book = args;
        _currentPage = args.currentPage;
        _totalPages = args.totalPages;
        _currentChapterIndex = _chapters.indexWhere(
          (c) => c.startPage <= _currentPage,
        );
        if (_currentChapterIndex < 0) _currentChapterIndex = 0;
      });
    }
  }

  @override
  void dispose() {
    _barsController.dispose();
    _tocController.dispose();
    super.dispose();
  }

  void _toggleBars() {
    // TODO: Replace with Riverpod/Bloc for production state management
    setState(() => _barsVisible = !_barsVisible);
    if (_barsVisible) {
      _barsController.forward();
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    } else {
      _barsController.reverse();
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    }
  }

  void _toggleToc() {
    // TODO: Replace with Riverpod/Bloc for production state management
    setState(() => _isTocVisible = !_isTocVisible);
    if (_isTocVisible) {
      _tocController.forward();
    } else {
      _tocController.reverse();
    }
  }

  void _showSettingsSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => ReaderSettingsSheet(
        fontSize: _fontSize,
        lineSpacing: _lineSpacing,
        fontFamily: _fontFamily,
        readerTheme: _readerTheme,
        onFontSizeChanged: (v) => setState(() => _fontSize = v),
        onLineSpacingChanged: (v) => setState(() => _lineSpacing = v),
        onFontFamilyChanged: (v) => setState(() => _fontFamily = v),
        onThemeChanged: (v) => setState(() => _readerTheme = v),
      ),
    );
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
        break;
      case 2:
        Navigator.pushNamed(context, AppRoutes.settingsScreen);
        break;
    }
  }

  Color get _bgColor {
    switch (_readerTheme) {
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
    switch (_readerTheme) {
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

  double get _readingProgress =>
      _totalPages > 0 ? _currentPage / _totalPages : 0.0;

  String get _currentChapterTitle {
    if (_chapters.isEmpty) return 'Chapter 1';
    return _chapters[_currentChapterIndex.clamp(0, _chapters.length - 1)].title;
  }

  int get _minutesLeft {
    final pagesLeft = _totalPages - _currentPage;
    return (pagesLeft * 1.8).round();
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width >= 600;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value:
          _readerTheme == ReaderTheme.light || _readerTheme == ReaderTheme.sepia
          ? SystemUiOverlayStyle.dark
          : SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: _bgColor,
        body: isTablet ? _buildTabletLayout() : _buildPhoneLayout(),
        bottomNavigationBar: isTablet
            ? null
            : (_barsVisible
                  ? AppNavigation(currentIndex: _navIndex, onTap: _onNavTap)
                  : null),
      ),
    );
  }

  Widget _buildPhoneLayout() {
    return Stack(
      children: [
        // Main reading content
        GestureDetector(
          onTap: _toggleBars,
          child: ReaderContentWidget(
            book: _book,
            fontSize: _fontSize,
            lineSpacing: _lineSpacing,
            fontFamily: _fontFamily,
            textColor: _textColor,
            bgColor: _bgColor,
            currentPage: _currentPage,
            totalPages: _totalPages,
            onPageChanged: (page) => setState(() => _currentPage = page),
          ),
        ),
        // Top bar
        FadeTransition(
          opacity: _barsAnimation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, -1),
              end: Offset.zero,
            ).animate(_barsAnimation),
            child: ReaderTopBar(
              title: _book?.title ?? 'Reading',
              chapterTitle: _currentChapterTitle,
              progress: _readingProgress,
              textColor: _textColor,
              bgColor: _bgColor,
              onBack: () => Navigator.pop(context),
              onToc: _toggleToc,
            ),
          ),
        ),
        // Bottom bar
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: FadeTransition(
            opacity: _barsAnimation,
            child: SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 1),
                end: Offset.zero,
              ).animate(_barsAnimation),
              child: ReaderBottomBar(
                currentPage: _currentPage,
                totalPages: _totalPages,
                minutesLeft: _minutesLeft,
                textColor: _textColor,
                bgColor: _bgColor,
                onSettings: _showSettingsSheet,
                onPrevPage: () {
                  if (_currentPage > 0) {
                    setState(() => _currentPage--);
                  }
                },
                onNextPage: () {
                  if (_currentPage < _totalPages - 1) {
                    setState(() => _currentPage++);
                  }
                },
              ),
            ),
          ),
        ),
        // Table of Contents overlay
        if (_isTocVisible)
          GestureDetector(
            onTap: _toggleToc,
            child: Container(color: Colors.black.withAlpha(102)),
          ),
        SlideTransition(
          position: _tocSlide,
          child: SizedBox(
            width: 280,
            child: TableOfContentsWidget(
              chapters: _chapters,
              currentChapterIndex: _currentChapterIndex,
              textColor: _textColor,
              bgColor: _bgColor,
              onChapterTap: (index) {
                setState(() {
                  _currentChapterIndex = index;
                  _currentPage = _chapters[index].startPage;
                });
                _toggleToc();
              },
              onClose: _toggleToc,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTabletLayout() {
    return SafeArea(
      child: Row(
        children: [
          AppNavigationRail(currentIndex: _navIndex, onTap: _onNavTap),
          if (_isTocVisible)
            SizedBox(
              width: 260,
              child: TableOfContentsWidget(
                chapters: _chapters,
                currentChapterIndex: _currentChapterIndex,
                textColor: _textColor,
                bgColor: _bgColor,
                onChapterTap: (index) {
                  setState(() {
                    _currentChapterIndex = index;
                    _currentPage = _chapters[index].startPage;
                  });
                  _toggleToc();
                },
                onClose: _toggleToc,
                embedded: true,
              ),
            ),
          Expanded(
            child: Stack(
              children: [
                GestureDetector(
                  onTap: _toggleBars,
                  child: ReaderContentWidget(
                    book: _book,
                    fontSize: _fontSize + 2,
                    lineSpacing: _lineSpacing,
                    fontFamily: _fontFamily,
                    textColor: _textColor,
                    bgColor: _bgColor,
                    currentPage: _currentPage,
                    totalPages: _totalPages,
                    isTablet: true,
                    onPageChanged: (page) =>
                        setState(() => _currentPage = page),
                  ),
                ),
                FadeTransition(
                  opacity: _barsAnimation,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0, -1),
                      end: Offset.zero,
                    ).animate(_barsAnimation),
                    child: ReaderTopBar(
                      title: _book?.title ?? 'Reading',
                      chapterTitle: _currentChapterTitle,
                      progress: _readingProgress,
                      textColor: _textColor,
                      bgColor: _bgColor,
                      onBack: () => Navigator.pop(context),
                      onToc: _toggleToc,
                    ),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: FadeTransition(
                    opacity: _barsAnimation,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0, 1),
                        end: Offset.zero,
                      ).animate(_barsAnimation),
                      child: ReaderBottomBar(
                        currentPage: _currentPage,
                        totalPages: _totalPages,
                        minutesLeft: _minutesLeft,
                        textColor: _textColor,
                        bgColor: _bgColor,
                        onSettings: _showSettingsSheet,
                        onPrevPage: () {
                          if (_currentPage > 0) {
                            setState(() => _currentPage--);
                          }
                        },
                        onNextPage: () {
                          if (_currentPage < _totalPages - 1) {
                            setState(() => _currentPage++);
                          }
                        },
                      ),
                    ),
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

// ── Models ─────────────────────────────────────────────────────────────────

enum ReaderTheme { light, sepia, dark, amoled }

class ChapterData {
  final int index;
  final String title;
  final int startPage;
  final int wordCount;

  const ChapterData({
    required this.index,
    required this.title,
    required this.startPage,
    required this.wordCount,
  });

  factory ChapterData.fromMap(Map<String, dynamic> map) {
    return ChapterData(
      index: map['index'] as int,
      title: map['title'] as String,
      startPage: map['startPage'] as int,
      wordCount: map['wordCount'] as int,
    );
  }

  Map<String, dynamic> toMap() => {
    'index': index,
    'title': title,
    'startPage': startPage,
    'wordCount': wordCount,
  };

  String get readingTime {
    final minutes = (wordCount / 200).round();
    if (minutes < 60) return '${minutes}m read';
    return '${minutes ~/ 60}h ${minutes % 60}m read';
  }
}
