import 'package:flutter/material.dart';

class SlideReader extends StatelessWidget {
  final List<String> pages;
  final int initialPage;
  final ValueChanged<int>? onPageChanged;
  final TextStyle textStyle;
  const SlideReader({
    super.key,
    required this.pages,
    required this.initialPage,
    required this.textStyle,
    this.onPageChanged,
  });

  @override
  Widget build(BuildContext context) {
    final controller = PageController(initialPage: initialPage);
    return PageView.builder(
      controller: controller,
      onPageChanged: onPageChanged,
      itemCount: pages.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
          child: SingleChildScrollView(
            physics: const NeverScrollableScrollPhysics(),
            child: Text(
              pages[index],
              textAlign: TextAlign.justify,
              style: textStyle,
            ),
          ),
        );
      },
    );
  }
}
