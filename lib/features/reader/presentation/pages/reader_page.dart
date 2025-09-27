import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../../core/pagination/text_paginator.dart';
import '../../../../core/types/reader_enums.dart';
import '../../domain/models/reader_settings.dart';
import '../providers/content_provider.dart';
import '../providers/settings_provider.dart';
import '../widgets/settings_sheet.dart';
import '../widgets/transitions/slide_reader.dart';
import '../widgets/transitions/page_flip_reader.dart';

class ReaderPage extends ConsumerStatefulWidget {
  const ReaderPage({super.key});

  @override
  ConsumerState<ReaderPage> createState() => _ReaderPageState();
}

class _ReaderPageState extends ConsumerState<ReaderPage> {
  final _paginator = const TextPaginator();
  int currentIndex = 0;

  TextStyle _styleFrom(ReaderSettings s, BuildContext context) {
    final base = switch (s.fontFamily) {
      'merriweather' => GoogleFonts.merriweather(),
      'libre_baskerville' => GoogleFonts.libreBaskerville(),
      'noto_serif' => GoogleFonts.notoSerif(),
      _ => GoogleFonts.lora(),
    };
    return base.copyWith(
      fontSize: s.fontSize,
      height: s.lineHeight,
      color: Theme.of(context).textTheme.bodyLarge?.color,
    );
  }

  @override
  Widget build(BuildContext context) {
    final settings = ref.watch(settingsProvider);
    final asyncText = ref.watch(bookTextProvider);

    return asyncText.when(
      loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, st) => Scaffold(body: Center(child: Text('Error: $e'))),
      data: (text) {
        return LayoutBuilder(
          builder: (context, constraints) {
            final pages = _paginator.paginate(
              text: text,
              style: _styleFrom(settings, context),
              size: constraints.biggest,
            );
            final style = _styleFrom(settings, context);
            final reader = switch (settings.transition) {
              TransitionStyle.slide => SlideReader(
                pages: pages,
                initialPage: currentIndex,
                textStyle: style,
                onPageChanged: (i) => setState(() => currentIndex = i),
              ),
              // Replace fade and curl with page_flip powered transitions
              TransitionStyle.fade => PageFlipReader(
                pages: pages,
                initialPage: currentIndex,
                textStyle: style,
              ),
              TransitionStyle.curl => PageFlipReader(
                pages: pages,
                initialPage: currentIndex,
                textStyle: style,
              ),
            };

            return Scaffold(
              appBar: AppBar(
                title: const Text('Book Reader'),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.settings),
                    onPressed: () => showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      builder: (_) => const SettingsSheet(),
                    ),
                  )
                ],
              ),
              body: reader,
            );
          },
        );
      },
    );
  }
}
