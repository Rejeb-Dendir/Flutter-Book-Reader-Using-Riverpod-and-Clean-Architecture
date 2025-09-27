import 'package:equatable/equatable.dart';
import '../../../../core/types/reader_enums.dart';

class ReaderSettings extends Equatable {
  final double fontSize;
  final double lineHeight;
  final String fontFamily; // key used to map via GoogleFonts
  final ReaderThemeMode theme;
  final TransitionStyle transition;

  const ReaderSettings({
    this.fontSize = 18,
    this.lineHeight = 1.4,
    this.fontFamily = 'lora',
    this.theme = ReaderThemeMode.sepia,
    this.transition = TransitionStyle.curl,
  });

  ReaderSettings copyWith({
    double? fontSize,
    double? lineHeight,
    String? fontFamily,
    ReaderThemeMode? theme,
    TransitionStyle? transition,
  }) => ReaderSettings(
        fontSize: fontSize ?? this.fontSize,
        lineHeight: lineHeight ?? this.lineHeight,
        fontFamily: fontFamily ?? this.fontFamily,
        theme: theme ?? this.theme,
        transition: transition ?? this.transition,
      );

  @override
  List<Object?> get props => [fontSize, lineHeight, fontFamily, theme, transition];
}
