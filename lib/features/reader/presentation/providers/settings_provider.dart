import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../reader/domain/models/reader_settings.dart';
import '../../../../core/types/reader_enums.dart';

class SettingsNotifier extends StateNotifier<ReaderSettings> {
  SettingsNotifier() : super(const ReaderSettings());

  void setFontSize(double value) => state = state.copyWith(fontSize: value);
  void setLineHeight(double value) => state = state.copyWith(lineHeight: value);
  void setFontFamily(String value) => state = state.copyWith(fontFamily: value);
  void setTheme(ReaderThemeMode value) => state = state.copyWith(theme: value);
  void setTransition(TransitionStyle value) => state = state.copyWith(transition: value);
}

final settingsProvider = StateNotifierProvider<SettingsNotifier, ReaderSettings>((ref) {
  return SettingsNotifier();
});
