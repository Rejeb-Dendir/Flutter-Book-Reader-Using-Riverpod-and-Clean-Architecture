import 'package:flutter/material.dart';

class FadeReader extends StatefulWidget {
  final List<String> pages;
  final int initialPage;
  final ValueChanged<int>? onPageChanged;
  final TextStyle textStyle;
  const FadeReader({
    super.key,
    required this.pages,
    required this.initialPage,
    required this.textStyle,
    this.onPageChanged,
  });

  @override
  State<FadeReader> createState() => _FadeReaderState();
}

class _FadeReaderState extends State<FadeReader> {
  late int index = widget.initialPage;

  void _go(int delta) {
    final next = (index + delta).clamp(0, widget.pages.length - 1);
    if (next != index) {
      setState(() => index = next);
      widget.onPageChanged?.call(next);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapUp: (d) {
        final w = MediaQuery.of(context).size.width;
        if (d.localPosition.dx > w * 0.5) {
          _go(1);
        } else {
          _go(-1);
        }
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
        child: Center(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            switchInCurve: Curves.easeOut,
            switchOutCurve: Curves.easeIn,
            child: Text(
              key: ValueKey(index),
              widget.pages[index],
              textAlign: TextAlign.justify,
              style: widget.textStyle,
            ),
          ),
        ),
      ),
    );
  }
}
