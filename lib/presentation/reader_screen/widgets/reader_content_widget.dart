import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../library_screen/library_screen.dart';

class ReaderContentWidget extends StatefulWidget {
  final BookData? book;
  final double fontSize;
  final double lineSpacing;
  final String fontFamily;
  final Color textColor;
  final Color bgColor;
  final int currentPage;
  final int totalPages;
  final bool isTablet;
  final ValueChanged<int> onPageChanged;

  const ReaderContentWidget({
    super.key,
    required this.book,
    required this.fontSize,
    required this.lineSpacing,
    required this.fontFamily,
    required this.textColor,
    required this.bgColor,
    required this.currentPage,
    required this.totalPages,
    this.isTablet = false,
    required this.onPageChanged,
  });

  @override
  State<ReaderContentWidget> createState() => _ReaderContentWidgetState();
}

class _ReaderContentWidgetState extends State<ReaderContentWidget> {
  final PageController _pageController = PageController();
  double _dragStart = 0;

  // Mock EPUB content pages
  static const List<String> _mockPages = [
    '''It was Arliden's bad luck to have his wagon break down on the same day the troupers arrived in Tarbean.

The city smelled of smoke and old fish. Kvothe sat on the wagon's tailgate, feet dangling, watching the troupers set up their stage in the square. They moved with practiced ease, each person knowing their role without being told.

He had been watching performers his whole life, of course. But there was something different about these. Something in the way they carried themselves, as if the stage were the most natural place in the world.

His father appeared at his shoulder. "What do you think?" Arliden asked.

"They're good," Kvothe admitted.

His father smiled, that particular smile that meant he knew something you didn't. "They're Edema Ruh," he said. "They were born good."''',
    '''The next morning Kvothe wokebefore dawn with a plan already forming in his mind. The inn was quiet, only the distant sound of the baker's boy making his rounds breaking the stillness.

He dressed quietly, careful not to wake his father, and slipped out into the grey morning light. The square was empty now, the troupers' wagon parked at the far end, its bright colors muted in the early mist.

Kvothe stood at the edge of the square for a long moment, watching, thinking. Then he walked forward.''',
    '''The woman who answered his knock was perhaps thirty, with quick dark eyes and the kind of face that had laughed a great deal.

"You're the boy from yesterday," she said. It wasn't a question.

"My name is Kvothe." He met her eyes steadily. "I want to learn."

She studied him for a moment with those sharp eyes. Behind her, he could hear the sounds of the troupe waking, the smell of porridge drifting through the wagon's open windows.

"Learn what, exactly?" she asked.

"Everything you know," he said simply.

She laughed at that — a real laugh, surprised out of her. "Well," she said, stepping back to let him in, "at least you're honest about your ambitions."''',
    '''The Edema Ruh taught him many things in those weeks.

They taught him how to fall without hurting himself, how to tumble and roll on hard ground. They taught him card tricks and sleight of hand, how to swallow fire and breathe it back out again in a rush of orange flame.

But most importantly, they taught him music.

Not just the mechanics of it — though he learned those too, the proper way to hold a lute, the calluses that had to be built up slowly on the fingertips. They taught him to listen. To hear the music in everything: in the rhythm of hoofbeats, in the pattern of rain on canvas, in the particular silence that falls just before dawn.

"Music isn't something you do," old Abenthy told him one evening. "It's something you are."''',
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  TextStyle _getBodyStyle() {
    switch (widget.fontFamily) {
      case 'Georgia':
        return TextStyle(
          fontFamily: 'Georgia',
          fontSize: widget.fontSize,
          height: widget.lineSpacing,
          color: widget.textColor,
        );
      case 'Helvetica':
        return TextStyle(
          fontFamily: 'Helvetica',
          fontSize: widget.fontSize,
          height: widget.lineSpacing,
          color: widget.textColor,
        );
      default: // Literata
        return GoogleFonts.literata(
          fontSize: widget.fontSize,
          height: widget.lineSpacing,
          color: widget.textColor,
          fontWeight: FontWeight.w400,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final horizontalPadding = widget.isTablet
        ? (screenWidth * 0.12).clamp(48.0, 120.0)
        : 24.0;

    return Container(
      color: widget.bgColor,
      child: GestureDetector(
        onHorizontalDragStart: (d) => _dragStart = d.globalPosition.dx,
        onHorizontalDragEnd: (d) {
          final delta = d.globalPosition.dx - _dragStart;
          if (delta < -40 && widget.currentPage < widget.totalPages - 1) {
            widget.onPageChanged(widget.currentPage + 1);
          } else if (delta > 40 && widget.currentPage > 0) {
            widget.onPageChanged(widget.currentPage - 1);
          }
        },
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: 60,
            ),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              transitionBuilder: (child, animation) =>
                  FadeTransition(opacity: animation, child: child),
              child: SingleChildScrollView(
                key: ValueKey(widget.currentPage),
                child: Text(
                  _mockPages[widget.currentPage % _mockPages.length],
                  style: _getBodyStyle(),
                  textAlign: TextAlign.justify,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
