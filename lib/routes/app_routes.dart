import 'package:flutter/material.dart';

import '../presentation/library_screen/library_screen.dart';
import '../presentation/reader_screen/reader_screen.dart';
import '../presentation/settings_screen/settings_screen.dart';

class AppRoutes {
  static const String initial = '/';
  static const String libraryScreen = '/library-screen';
  static const String readerScreen = '/reader-screen';
  static const String settingsScreen = '/settings-screen';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const LibraryScreen(),
    libraryScreen: (context) => const LibraryScreen(),
    readerScreen: (context) => const ReaderScreen(),
    settingsScreen: (context) => const SettingsScreen(),
  };
}
