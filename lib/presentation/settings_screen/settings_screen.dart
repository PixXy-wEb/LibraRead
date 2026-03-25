import '../../core/app_export.dart';
import '../../services/epub_import_service.dart';
import '../reader_screen/reader_screen.dart';
import './widgets/about_section_widget.dart';
import './widgets/reading_preferences_widget.dart';
import './widgets/settings_preview_widget.dart';

// TODO: Replace with Riverpod/Bloc for production state management

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  int _navIndex = 2;

  // Reading preferences state
  // TODO: Replace with Riverpod/Bloc + SharedPreferences for production
  double _defaultFontSize = 17.0;
  double _defaultLineSpacing = 1.7;
  String _defaultFontFamily = 'Literata';
  ReaderTheme _defaultTheme = ReaderTheme.light;
  bool _keepScreenOn = true;
  bool _pageAnimations = true;
  bool _showProgressBar = true;
  bool _autoNightMode = false;
  String _tapToTurn = 'Tap edges';

  // Library preferences
  String _sortOrder = 'Last Read';
  bool _showCovers = true;
  bool _autoAddDownloads = false;
  bool _showReadingStats = true;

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
        break;
    }
  }

  Future<void> _importEpubFromSettings() async {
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

    if (result == null) return;

    final bookMap = EpubImportService.buildBookMap(result);
    await EpubImportService.saveImportedBook(bookMap);

    if (!mounted) return;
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

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width >= 600;

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: isTablet ? _buildTabletLayout() : _buildPhoneLayout(),
      bottomNavigationBar: isTablet
          ? null
          : AppNavigation(currentIndex: _navIndex, onTap: _onNavTap),
    );
  }

  Widget _buildPhoneLayout() {
    return SafeArea(
      bottom: false,
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _buildHeader()),
          SliverToBoxAdapter(
            child: SettingsPreviewWidget(
              fontSize: _defaultFontSize,
              lineSpacing: _defaultLineSpacing,
              fontFamily: _defaultFontFamily,
              theme: _defaultTheme,
            ),
          ),
          SliverToBoxAdapter(
            child: ReadingPreferencesWidget(
              fontSize: _defaultFontSize,
              lineSpacing: _defaultLineSpacing,
              fontFamily: _defaultFontFamily,
              readerTheme: _defaultTheme,
              keepScreenOn: _keepScreenOn,
              pageAnimations: _pageAnimations,
              showProgressBar: _showProgressBar,
              autoNightMode: _autoNightMode,
              tapToTurn: _tapToTurn,
              onFontSizeChanged: (v) => setState(() => _defaultFontSize = v),
              onLineSpacingChanged: (v) =>
                  setState(() => _defaultLineSpacing = v),
              onFontFamilyChanged: (v) =>
                  setState(() => _defaultFontFamily = v),
              onThemeChanged: (v) => setState(() => _defaultTheme = v),
              onKeepScreenOnChanged: (v) => setState(() => _keepScreenOn = v),
              onPageAnimationsChanged: (v) =>
                  setState(() => _pageAnimations = v),
              onShowProgressBarChanged: (v) =>
                  setState(() => _showProgressBar = v),
              onAutoNightModeChanged: (v) => setState(() => _autoNightMode = v),
              onTapToTurnChanged: (v) => setState(() => _tapToTurn = v),
            ),
          ),
          SliverToBoxAdapter(
            child: LibraryPreferencesWidget(
              sortOrder: _sortOrder,
              showCovers: _showCovers,
              autoAddDownloads: _autoAddDownloads,
              showReadingStats: _showReadingStats,
              onSortOrderChanged: (v) => setState(() => _sortOrder = v),
              onShowCoversChanged: (v) => setState(() => _showCovers = v),
              onAutoAddDownloadsChanged: (v) =>
                  setState(() => _autoAddDownloads = v),
              onShowReadingStatsChanged: (v) =>
                  setState(() => _showReadingStats = v),
            ),
          ),
          const SliverToBoxAdapter(child: AboutSectionWidget()),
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
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Settings column
                Expanded(
                  flex: 3,
                  child: CustomScrollView(
                    slivers: [
                      SliverToBoxAdapter(child: _buildHeader()),
                      SliverToBoxAdapter(
                        child: ReadingPreferencesWidget(
                          fontSize: _defaultFontSize,
                          lineSpacing: _defaultLineSpacing,
                          fontFamily: _defaultFontFamily,
                          readerTheme: _defaultTheme,
                          keepScreenOn: _keepScreenOn,
                          pageAnimations: _pageAnimations,
                          showProgressBar: _showProgressBar,
                          autoNightMode: _autoNightMode,
                          tapToTurn: _tapToTurn,
                          onFontSizeChanged: (v) =>
                              setState(() => _defaultFontSize = v),
                          onLineSpacingChanged: (v) =>
                              setState(() => _defaultLineSpacing = v),
                          onFontFamilyChanged: (v) =>
                              setState(() => _defaultFontFamily = v),
                          onThemeChanged: (v) =>
                              setState(() => _defaultTheme = v),
                          onKeepScreenOnChanged: (v) =>
                              setState(() => _keepScreenOn = v),
                          onPageAnimationsChanged: (v) =>
                              setState(() => _pageAnimations = v),
                          onShowProgressBarChanged: (v) =>
                              setState(() => _showProgressBar = v),
                          onAutoNightModeChanged: (v) =>
                              setState(() => _autoNightMode = v),
                          onTapToTurnChanged: (v) =>
                              setState(() => _tapToTurn = v),
                        ),
                      ),
                      SliverToBoxAdapter(
                        child: LibraryPreferencesWidget(
                          sortOrder: _sortOrder,
                          showCovers: _showCovers,
                          autoAddDownloads: _autoAddDownloads,
                          showReadingStats: _showReadingStats,
                          onSortOrderChanged: (v) =>
                              setState(() => _sortOrder = v),
                          onShowCoversChanged: (v) =>
                              setState(() => _showCovers = v),
                          onAutoAddDownloadsChanged: (v) =>
                              setState(() => _autoAddDownloads = v),
                          onShowReadingStatsChanged: (v) =>
                              setState(() => _showReadingStats = v),
                        ),
                      ),
                      const SliverToBoxAdapter(child: AboutSectionWidget()),
                      const SliverToBoxAdapter(child: SizedBox(height: 80)),
                    ],
                  ),
                ),
                // Live preview column
                Container(
                  width: 280,
                  decoration: const BoxDecoration(
                    border: Border(
                      left: BorderSide(color: AppTheme.outlineVariant),
                    ),
                  ),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        const SizedBox(height: 8),
                        Text(
                          'Live Preview',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.outline,
                          ),
                        ),
                        const SizedBox(height: 16),
                        SettingsPreviewWidget(
                          fontSize: _defaultFontSize,
                          lineSpacing: _defaultLineSpacing,
                          fontFamily: _defaultFontFamily,
                          theme: _defaultTheme,
                          expanded: true,
                        ),
                      ],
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

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Settings',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: AppTheme.onSurface,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Customize your reading experience',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 13,
              color: AppTheme.outline,
            ),
          ),
          const SizedBox(height: 16),
          // Import ePub button
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: _importEpubFromSettings,
              icon: const Icon(Icons.upload_file_rounded, size: 18),
              label: Text(
                'Import ePub from Device',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppTheme.primary,
                side: const BorderSide(color: AppTheme.primary),
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
