import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'features/reader/presentation/providers/settings_provider.dart';
import 'features/reader/presentation/pages/reader_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  runApp(const ProviderScope(child: BookReaderApp()));
}

class BookReaderApp extends ConsumerWidget {
  const BookReaderApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);
    final theme = AppTheme.themeFor(settings.theme);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Book Reader',
      theme: theme,
      home: const ReaderPage(),
    );
  }
}
