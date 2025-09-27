import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/types/reader_enums.dart';
import '../providers/settings_provider.dart';

class SettingsSheet extends ConsumerWidget {
  const SettingsSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(settingsProvider);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text('Reader Settings', style: Theme.of(context).textTheme.titleLarge),
                const Spacer(),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () => Navigator.of(context).maybePop(),
                ),
              ],
            ),
            const SizedBox(height: 8),
            _FontFamilyDropdown(current: settings.fontFamily),
            const SizedBox(height: 12),
            _LabeledSlider(
              label: 'Font Size',
              value: settings.fontSize,
              min: 14,
              max: 28,
              onChanged: (v) => ref.read(settingsProvider.notifier).setFontSize(v),
            ),
            const SizedBox(height: 8),
            _LabeledSlider(
              label: 'Line Height',
              value: settings.lineHeight,
              min: 1.1,
              max: 2.0,
              onChanged: (v) => ref.read(settingsProvider.notifier).setLineHeight(v),
            ),
            const SizedBox(height: 8),
            _ThemeSelector(current: settings.theme),
            const SizedBox(height: 8),
            _TransitionSelector(current: settings.transition),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

class _LabeledSlider extends StatelessWidget {
  final String label;
  final double value;
  final double min;
  final double max;
  final ValueChanged<double> onChanged;
  const _LabeledSlider({
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(label, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(width: 8),
            Text(value.toStringAsFixed(1)),
          ],
        ),
        Slider(value: value, min: min, max: max, onChanged: onChanged),
      ],
    );
  }
}

class _FontFamilyDropdown extends ConsumerWidget {
  final String current;
  const _FontFamilyDropdown({required this.current});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    const options = {
      'lora': 'Lora',
      'merriweather': 'Merriweather',
      'libre_baskerville': 'Libre Baskerville',
      'noto_serif': 'Noto Serif',
    };
    return Row(
      children: [
        Text('Font Family', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(width: 12),
        DropdownButton<String>(
          value: current,
          items: options.entries
              .map((e) => DropdownMenuItem(value: e.key, child: Text(e.value)))
              .toList(),
          onChanged: (v) => v == null ? null : ref.read(settingsProvider.notifier).setFontFamily(v),
        ),
      ],
    );
  }
}

class _ThemeSelector extends ConsumerWidget {
  final ReaderThemeMode current;
  const _ThemeSelector({required this.current});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Row(
      children: [
        Text('Theme', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(width: 12),
        SegmentedButton<ReaderThemeMode>(
          segments: const [
            ButtonSegment(value: ReaderThemeMode.light, label: Text('Light')),
            ButtonSegment(value: ReaderThemeMode.dark, label: Text('Dark')),
            ButtonSegment(value: ReaderThemeMode.sepia, label: Text('Sepia')),
          ],
          selected: {current},
          onSelectionChanged: (v) => ref.read(settingsProvider.notifier).setTheme(v.first),
        ),
      ],
    );
  }
}

class _TransitionSelector extends ConsumerWidget {
  final TransitionStyle current;
  const _TransitionSelector({required this.current});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Row(
      children: [
        Text('Transition', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(width: 12),
        Expanded(
          child: SegmentedButton<TransitionStyle>(
            segments: const [
              ButtonSegment(value: TransitionStyle.slide, label: Text('Slide')),
              ButtonSegment(value: TransitionStyle.curl, label: Text('Curl')),
              ButtonSegment(value: TransitionStyle.fade, label: Text('Fade')),
            ],
            selected: {current},
            onSelectionChanged: (v) => ref.read(settingsProvider.notifier).setTransition(v.first),
          ),
        ),
      ],
    );
  }
}
