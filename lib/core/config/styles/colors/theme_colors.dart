import 'package:material_ui/material_ui.dart';
import 'package:theme_extensions_annotation/theme_extension_annotation.dart';

part 'theme_colors.g.dart';

@ThemeExtended()
class CustomColorTheme with _$CustomColorTheme {
  const factory CustomColorTheme({
    @ThemeProperty() required Color scaffoldBackground,
    @ThemeProperty() required Color dialogBackground,
    @ThemeProperty() required Color baseShadow,
    @ThemeProperty() required Color textFieldError,
    @ThemeProperty() required Color textFieldCursor,
    @ThemeProperty() required Color textFieldFocus,
    @ThemeProperty() required Color textFieldUnfocus,
    @ThemeProperty() required Color textFieldBackground,
    @ThemeProperty() required Color primaryButtonBackground,
    @ThemeProperty() required Color primaryButtonOverlay,
    @ThemeProperty() required Color inactivePrimaryButtonBackground,
    @ThemeProperty() required Color checkBoxActiveBackground,
    @ThemeProperty() required Color checkBoxInactiveBackground,
    @ThemeProperty() required Color checkBoxActiveCheck,
    @ThemeProperty() required Color checkBoxActiveBorder,
    @ThemeProperty() required Color checkBoxInactiveBorder,
    @ThemeProperty() required Color authorizationPanelBackground,
    @ThemeProperty() required Color authorizationErrorIcon,
    @ThemeProperty() required Color authorizationErrorBackground,
    @ThemeProperty() required Color textFieldSuffixIcon,
    @ThemeProperty() required Color textFieldRequiredIcon,
    @ThemeProperty() required Color panelBackground,
    @ThemeProperty() required Color screenBackButtonBackground,
    @ThemeProperty() required Color screenBackButtonIcon,
    @ThemeProperty() required Color screenBackButtonHover,
    @ThemeProperty() required Color primary,
  }) = _CustomColorTheme;

  static CustomColorThemeExtension get defaults => CustomColorThemeExtension(
    CustomColorTheme(
      scaffoldBackground: const Color.fromARGB(255, 231, 231, 228),
      dialogBackground: Colors.white,
      baseShadow: Colors.black12,
      textFieldError: const Color.fromARGB(255, 255, 50, 50),
      textFieldCursor: Colors.black,
      textFieldFocus: Colors.blue,
      textFieldBackground: Colors.white,
      textFieldUnfocus: const Color.fromARGB(255, 212, 212, 212),
      primaryButtonBackground: Colors.blue,
      primaryButtonOverlay: Colors.white,
      inactivePrimaryButtonBackground: const Color.fromARGB(255, 207, 207, 207),
      checkBoxActiveBackground: Colors.blue,
      checkBoxInactiveBackground: Colors.white,
      checkBoxActiveCheck: Colors.white,
      checkBoxActiveBorder: Colors.blue,
      checkBoxInactiveBorder: Colors.grey,
      authorizationPanelBackground: Colors.white,
      authorizationErrorBackground: const Color.fromARGB(33, 244, 67, 54),
      authorizationErrorIcon: Colors.red,
      textFieldSuffixIcon: Color.fromARGB(255, 212, 212, 212),
      textFieldRequiredIcon: Colors.red,
      panelBackground: Colors.white,
      screenBackButtonBackground: Colors.white,
      screenBackButtonHover: Colors.grey,
      screenBackButtonIcon: const Color.fromARGB(255, 69, 69, 69),
      primary: Colors.blue,
    ),
  );
}
