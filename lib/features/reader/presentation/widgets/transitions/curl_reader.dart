import 'dart:math' as math;
import 'package:flutter/material.dart';

// A lightweight, CustomPainter-based page curl approximation.
// Drag horizontally to curl the current page revealing the next.
class CurlReader extends StatefulWidget {
  final List<String> pages;
  final int initialPage;
  final ValueChanged<int>? onPageChanged;
  final TextStyle textStyle;
  const CurlReader({
    super.key,
    required this.pages,
    required this.initialPage,
    required this.textStyle,
    this.onPageChanged,
  });

  @override
  State<CurlReader> createState() => _CurlReaderState();
}

class _CurlReaderState extends State<CurlReader> with SingleTickerProviderStateMixin {
  late int index = widget.initialPage;
  double drag = 0; // 0..1, where 1 is full turn
  bool dragging = false;
  late AnimationController _ac;

  @override
  void initState() {
    super.initState();
    _ac = AnimationController(vsync: this, duration: const Duration(milliseconds: 300))
      ..addListener(() {
        setState(() => drag = _ac.value);
      })
      ..addStatusListener((s) {
        if (s == AnimationStatus.completed) {
          // turn completed
          setState(() {
            index = (index + 1).clamp(0, widget.pages.length - 1);
          });
          widget.onPageChanged?.call(index);
          drag = 0;
          _ac.value = 0;
        }
      });
  }

  @override
  void dispose() {
    _ac.dispose();
    super.dispose();
  }

  void _onDrag(DragUpdateDetails d, Size size) {
    setState(() {
      final delta = -d.delta.dx / size.width;
      drag = (drag + delta).clamp(0.0, 1.0);
      dragging = true;
    });
  }

  void _onEnd(Size size) {
    if (!dragging) return;
    dragging = false;
    if (drag > 0.5 && index < widget.pages.length - 1) {
      _ac.forward(from: drag);
    } else {
      // cancel turn
      _ac.reverse(from: drag);
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasNext = index < widget.pages.length - 1;
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = constraints.biggest;
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onHorizontalDragUpdate: (d) => _onDrag(d, size),
          onHorizontalDragEnd: (_) => _onEnd(size),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Next page
              if (hasNext)
                _PageSurface(
                  text: widget.pages[index + 1],
                  textStyle: widget.textStyle,
                  depthShadow: true,
                ),
              // Current page with curl overlay
              _CurlSurface(
                text: widget.pages[index],
                textStyle: widget.textStyle,
                progress: drag,
              ),
            ],
          ),
        );
      },
    );
  }
}

class _PageSurface extends StatelessWidget {
  final String text;
  final TextStyle textStyle;
  final bool depthShadow;
  const _PageSurface({required this.text, required this.textStyle, this.depthShadow = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        boxShadow: depthShadow
            ? const [BoxShadow(color: Colors.black26, blurRadius: 20, offset: Offset(0, 10))]
            : null,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
      child: Text(text, style: textStyle, textAlign: TextAlign.justify),
    );
  }
}

class _CurlSurface extends StatelessWidget {
  final String text;
  final TextStyle textStyle;
  final double progress; // 0..1
  const _CurlSurface({required this.text, required this.textStyle, required this.progress});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _CurlPainter(progress: progress, theme: Theme.of(context)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
        child: Text(text, style: textStyle, textAlign: TextAlign.justify),
      ),
    );
  }
}

class _CurlPainter extends CustomPainter {
  final double progress;
  final ThemeData theme;
  _CurlPainter({required this.progress, required this.theme});

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0) return;
    final w = size.width;
    final h = size.height;
    final curl = Curves.easeInOut.transform(progress);

    // Fold width up to 40% of page
    final fold = (w * 0.4) * curl;
    final path = Path()
      ..moveTo(w, 0)
      ..lineTo(w - fold, 0)
      ..quadraticBezierTo(w - fold * 0.6, h * 0.5, w - fold, h)
      ..lineTo(w, h)
      ..close();

    // Shadow along fold
    final shadowPaint = Paint()
      ..shader = LinearGradient(
        colors: [Colors.black.withOpacity(0.20 * curl), Colors.transparent],
        begin: Alignment.centerRight,
        end: Alignment.centerLeft,
      ).createShader(Rect.fromLTWH(w - fold, 0, fold, h));

    canvas.save();
    canvas.drawPath(path, shadowPaint);

    // Highlight on revealed area
    final highlight = Paint()
      ..shader = LinearGradient(
        colors: [Colors.white.withOpacity(0.08 * curl), Colors.transparent],
        begin: Alignment.centerRight,
        end: Alignment.centerLeft,
      ).createShader(Rect.fromLTWH(w - fold, 0, fold, h));
    canvas.drawRect(Rect.fromLTWH(w - fold, 0, fold, h), highlight);

    // Subtle edge line
    final edge = Paint()
      ..color = Colors.black.withOpacity(0.15)
      ..style = PaintingStyle.stroke
      ..strokeWidth = math.max(1, 2 * curl);
    canvas.drawLine(Offset(w - fold, 0), Offset(w - fold, h), edge);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _CurlPainter oldDelegate) => oldDelegate.progress != progress;
}
