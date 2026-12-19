import 'package:material_ui/material_ui.dart';
import 'package:theme_extensions_annotation/theme_extension_annotation.dart';

part 'theme_colors.g.dart';

@ThemeExtended()
class CustomColorTheme with _$CustomColorTheme {
  const factory CustomColorTheme({
    @ThemeProperty() required Color scaffoldBackground,
    @ThemeProperty() required Color dialogBackground,
  }) = _CustomColorTheme;

  static CustomColorThemeExtension get defaultColors =>
      CustomColorThemeExtension(
        CustomColorTheme(
          scaffoldBackground: Colors.white,
          dialogBackground: Colors.white,
        ),
      );
}
