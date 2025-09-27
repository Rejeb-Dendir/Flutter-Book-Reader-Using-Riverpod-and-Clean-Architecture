import 'package:flutter/material.dart';
import 'package:page_flip/page_flip.dart';

class PageFlipReader extends StatelessWidget {
  final List<String> pages;
  final int initialPage; // currently not used by page_flip, kept for API symmetry
  final TextStyle textStyle;

  const PageFlipReader({
    super.key,
    required this.pages,
    required this.initialPage,
    required this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bg = theme.scaffoldBackgroundColor;

    // Build each page as a padded, justified text block matching slide reader aesthetics.
    final children = <Widget>[
      for (var i = 0; i < pages.length; i++)
        Container(
          color: bg,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
          child: Text(
            pages[i],
            textAlign: TextAlign.justify,
            style: textStyle,
          ),
        )
    ];

    // The lastPage appears after the final flip; provide a minimal end screen.
    final lastPage = Container(
      color: bg,
      child: const Center(
        child: Text(
          '• End •',
          style: TextStyle(letterSpacing: 1.2),
        ),
      ),
    );

    // Force PageFlipWidget to fully rebuild when typography or theme changes.
    // This ensures font size/family/line-height and dark mode apply immediately.
    final signature = [
      pages.length,
      textStyle.fontFamily,
      textStyle.fontSize,
      textStyle.height,
      theme.brightness,
      bg.value,
    ].join('-');

    return PageFlipWidget(
      key: ValueKey('flip-$signature'),
      backgroundColor: bg,
      lastPage: lastPage,
      children: children,
    );
  }
}
