import 'dart:convert';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Result returned after a successful ePub import.
class EpubImportResult {
  final String id;
  final String title;
  final String filePath;
  final Uint8List? bytes; // available on web

  const EpubImportResult({
    required this.id,
    required this.title,
    required this.filePath,
    this.bytes,
  });
}

/// Service responsible for picking ePub files from device storage
/// and persisting them in SharedPreferences.
class EpubImportService {
  static const _prefsKey = 'imported_books';

  /// Opens the native file picker filtered to .epub files.
  /// Returns [EpubImportResult] on success, null if cancelled or failed.
  static Future<EpubImportResult?> pickEpubFile() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['epub'],
        withData: kIsWeb, // load bytes on web; use path on mobile
      );

      if (result == null || result.files.isEmpty) return null;

      final file = result.files.first;
      final fileName = file.name;

      // Derive a human-readable title from the file name
      final title = _titleFromFileName(fileName);
      final id = 'imported_${DateTime.now().millisecondsSinceEpoch}';
      final filePath = kIsWeb ? fileName : (file.path ?? fileName);

      return EpubImportResult(
        id: id,
        title: title,
        filePath: filePath,
        bytes: file.bytes,
      );
    } catch (e) {
      debugPrint('EpubImportService: pickEpubFile error: $e');
      return null;
    }
  }

  /// Persists an imported book map to SharedPreferences.
  static Future<void> saveImportedBook(Map<String, dynamic> bookMap) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final existing = prefs.getStringList(_prefsKey) ?? [];
      existing.add(jsonEncode(bookMap));
      await prefs.setStringList(_prefsKey, existing);
    } catch (e) {
      debugPrint('EpubImportService: saveImportedBook error: $e');
    }
  }

  /// Loads all previously imported book maps from SharedPreferences.
  static Future<List<Map<String, dynamic>>> loadImportedBooks() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final stored = prefs.getStringList(_prefsKey) ?? [];
      return stored.map((s) => jsonDecode(s) as Map<String, dynamic>).toList();
    } catch (e) {
      debugPrint('EpubImportService: loadImportedBooks error: $e');
      return [];
    }
  }

  /// Removes an imported book by id from SharedPreferences.
  static Future<void> removeImportedBook(String id) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final existing = prefs.getStringList(_prefsKey) ?? [];
      existing.removeWhere((s) {
        try {
          final map = jsonDecode(s) as Map<String, dynamic>;
          return map['id'] == id;
        } catch (_) {
          return false;
        }
      });
      await prefs.setStringList(_prefsKey, existing);
    } catch (e) {
      debugPrint('EpubImportService: removeImportedBook error: $e');
    }
  }

  // ── Helpers ──────────────────────────────────────────────────────────────

  static String _titleFromFileName(String fileName) {
    // Remove .epub extension and replace underscores/hyphens with spaces
    final withoutExt = fileName.replaceAll(
      RegExp(r'\.epub$', caseSensitive: false),
      '',
    );
    final spaced = withoutExt.replaceAll(RegExp(r'[_\-]+'), ' ').trim();
    // Title-case each word
    return spaced
        .split(' ')
        .where((w) => w.isNotEmpty)
        .map((w) => w[0].toUpperCase() + w.substring(1))
        .join(' ');
  }

  /// Builds a [BookData]-compatible map from an [EpubImportResult].
  static Map<String, dynamic> buildBookMap(EpubImportResult result) {
    return {
      'id': result.id,
      'title': result.title,
      'author': 'Unknown Author',
      'coverUrl':
          'https://images.unsplash.com/photo-1463523789770-6b10b587f93a',
      'coverSemanticLabel': 'Open book on a wooden table with warm lighting',
      'progress': 0.0,
      'totalPages': 0,
      'currentPage': 0,
      'status': 'unread',
      'genre': 'Imported',
      'filePath': result.filePath,
      'lastReadAt': null,
      'estimatedMinutesLeft': 0,
    };
  }
}
