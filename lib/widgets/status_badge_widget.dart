import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_theme.dart';

enum BookStatus { unread, reading, finished }

class StatusBadgeWidget extends StatelessWidget {
  final BookStatus status;
  final bool compact;

  const StatusBadgeWidget({
    super.key,
    required this.status,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final config = _getConfig();
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 6 : 10,
        vertical: compact ? 2 : 4,
      ),
      decoration: BoxDecoration(
        color: config.bg,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 5,
            height: 5,
            decoration: BoxDecoration(
              color: config.dot,
              shape: BoxShape.circle,
            ),
          ),
          if (!compact) ...[
            const SizedBox(width: 5),
            Text(
              config.label,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: config.text,
                letterSpacing: 0.2,
              ),
            ),
          ],
        ],
      ),
    );
  }

  _BadgeConfig _getConfig() {
    switch (status) {
      case BookStatus.reading:
        return _BadgeConfig(
          bg: AppTheme.primaryContainer,
          dot: AppTheme.primary,
          text: AppTheme.primary,
          label: 'Reading',
        );
      case BookStatus.finished:
        return _BadgeConfig(
          bg: AppTheme.successContainer,
          dot: AppTheme.success,
          text: AppTheme.success,
          label: 'Finished',
        );
      case BookStatus.unread:
        return _BadgeConfig(
          bg: const Color(0xFFF0F0F0),
          dot: const Color(0xFF9E9E9E),
          text: const Color(0xFF6B6B6B),
          label: 'Unread',
        );
    }
  }
}

class _BadgeConfig {
  final Color bg, dot, text;
  final String label;
  const _BadgeConfig({
    required this.bg,
    required this.dot,
    required this.text,
    required this.label,
  });
}
