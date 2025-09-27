import 'package:flutter/widgets.dart';

class TextPaginator {
  const TextPaginator();

  List<String> paginate({
    required String text,
    required TextStyle style,
    required Size size,
    EdgeInsets padding = const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
    double lineHeight = 1.4,
  }) {
    final contentWidth = size.width - padding.horizontal;
    final contentHeight = size.height - padding.vertical;

    final pages = <String>[];
    int start = 0;
    final int total = text.length;
    final textDirection = TextDirection.ltr;

    while (start < total) {
      int low = start + 1;
      int high = total;
      int best = low;
      while (low <= high) {
        final mid = (low + high) >> 1;
        final span = TextSpan(text: text.substring(start, mid), style: style.copyWith(height: lineHeight));
        final tp = TextPainter(text: span, textDirection: textDirection, maxLines: null);
        tp.layout(maxWidth: contentWidth);
        final h = tp.size.height;
        if (h <= contentHeight) {
          best = mid;
          low = mid + 1;
        } else {
          high = mid - 1;
        }
      }
      // Safety to avoid infinite loops with very small sizes
      if (best <= start) {
        // Force at least some characters per page
        best = (start + 50).clamp(start + 1, total);
      }
      final pageText = text.substring(start, best).trimRight();
      pages.add(pageText);
      start = best;
    }
    return pages;
  }
}
