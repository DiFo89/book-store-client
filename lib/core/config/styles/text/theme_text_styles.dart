import 'package:book_store_client/core/config/styles/text/default_text_styles.dart';
import 'package:material_ui/material_ui.dart';
import 'package:theme_extensions_annotation/theme_extension_annotation.dart';

part 'theme_text_styles.g.dart';

@ThemeExtended()
class CustomTextTheme with _$CustomTextTheme {
  const factory CustomTextTheme({
    @ThemeProperty() required TextStyle defaultError,
    @ThemeProperty() required TextStyle screenTitle,
  }) = _CustomTextTheme;

  static CustomTextThemeExtension get defaultColors {
    final DefaultTextStyles textStyles = DefaultTextStyles();
    return CustomTextThemeExtension(
      CustomTextTheme(
        defaultError: textStyles.defaultError,
        screenTitle: textStyles.screenTitle,
      ),
    );
  }
}
