import 'package:book_store_client/core/config/styles/text/default_text_styles.dart';
import 'package:material_ui/material_ui.dart';
import 'package:theme_extensions_annotation/theme_extension_annotation.dart';

part 'theme_text_styles.g.dart';

@ThemeExtended()
class CustomTextTheme with _$CustomTextTheme {
  const factory CustomTextTheme({
    @ThemeProperty() required TextStyle defaultError,
    @ThemeProperty() required TextStyle screenTitle,
    @ThemeProperty() required TextStyle textField,
    @ThemeProperty() required TextStyle textFieldError,
    @ThemeProperty() required TextStyle textFieldHint,
    @ThemeProperty() required TextStyle activePrimaryButton,
    @ThemeProperty() required TextStyle inactivePrimatyButton,
    @ThemeProperty() required TextStyle authorizationTitle,
    @ThemeProperty() required TextStyle authorizationSutitle,
    @ThemeProperty() required TextStyle registrationText,
    @ThemeProperty() required TextStyle registrationLinkText,
    @ThemeProperty() required TextStyle authorizationError,
    @ThemeProperty() required TextStyle loginRemember,
    @ThemeProperty() required TextStyle screenSubtitle,
  }) = _CustomTextTheme;

  static CustomTextThemeExtension get defaults {
    final DefaultTextStyles textStyles = DefaultTextStyles();
    return CustomTextThemeExtension(
      CustomTextTheme(
        defaultError: textStyles.defaultError,
        screenTitle: textStyles.screenTitle,
        textField: textStyles.textField,
        textFieldError: textStyles.textFieldError,
        textFieldHint: textStyles.textFieldHint,
        activePrimaryButton: textStyles.activePrimaryButton,
        inactivePrimatyButton: textStyles.inactivePrimatyButton,
        authorizationTitle: textStyles.authorizationTitle,
        authorizationSutitle: textStyles.authorizationSutitle,
        registrationText: textStyles.registrationText,
        registrationLinkText: textStyles.registrationLinkText,
        authorizationError: textStyles.authorizationError,
        loginRemember: textStyles.loginRemember,
        screenSubtitle: textStyles.screenSubtitle,
      ),
    );
  }
}
