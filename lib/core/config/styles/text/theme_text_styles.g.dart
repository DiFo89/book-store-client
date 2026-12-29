// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'theme_text_styles.dart';

// **************************************************************************
// ThemeExtensionGenerator
// **************************************************************************

// ignore_for_file: invalid_null_aware_operator, unnecessary_this, prefer_const_constructors, unnecessary_const, prefer_const_literals_to_create_immutables, avoid_redundant_argument_values
final _CustomTextThemePrivateConstructorUsedError = UnsupportedError(
  "It seems like you constructed your class using `CustomTextTheme._()`. This constructor is only meant to be used by themeExtended and you are not supposed to need it nor use it.",
);

mixin _$CustomTextTheme {
  TextStyle get defaultError =>
      throw _CustomTextThemePrivateConstructorUsedError;
  TextStyle get screenTitle =>
      throw _CustomTextThemePrivateConstructorUsedError;
  TextStyle get textField => throw _CustomTextThemePrivateConstructorUsedError;
  TextStyle get textFieldError =>
      throw _CustomTextThemePrivateConstructorUsedError;
  TextStyle get textFieldHint =>
      throw _CustomTextThemePrivateConstructorUsedError;
  TextStyle get activePrimaryButton =>
      throw _CustomTextThemePrivateConstructorUsedError;
  TextStyle get inactivePrimatyButton =>
      throw _CustomTextThemePrivateConstructorUsedError;
  TextStyle get authorizationTitle =>
      throw _CustomTextThemePrivateConstructorUsedError;
  TextStyle get authorizationSutitle =>
      throw _CustomTextThemePrivateConstructorUsedError;
  TextStyle get registrationText =>
      throw _CustomTextThemePrivateConstructorUsedError;
  TextStyle get registrationLinkText =>
      throw _CustomTextThemePrivateConstructorUsedError;
  TextStyle get authorizationError =>
      throw _CustomTextThemePrivateConstructorUsedError;
  TextStyle get loginRemember =>
      throw _CustomTextThemePrivateConstructorUsedError;
  TextStyle get screenSubtitle =>
      throw _CustomTextThemePrivateConstructorUsedError;

  CustomTextTheme copyWith({
    TextStyle? defaultError,
    TextStyle? screenTitle,
    TextStyle? textField,
    TextStyle? textFieldError,
    TextStyle? textFieldHint,
    TextStyle? activePrimaryButton,
    TextStyle? inactivePrimatyButton,
    TextStyle? authorizationTitle,
    TextStyle? authorizationSutitle,
    TextStyle? registrationText,
    TextStyle? registrationLinkText,
    TextStyle? authorizationError,
    TextStyle? loginRemember,
    TextStyle? screenSubtitle,
  }) => throw _CustomTextThemePrivateConstructorUsedError;

  CustomTextTheme copyWithDecoration(CustomTextThemeDecoration? decoration) =>
      throw _CustomTextThemePrivateConstructorUsedError;
}

class _CustomTextTheme implements CustomTextTheme {
  final TextStyle defaultError;
  final TextStyle screenTitle;
  final TextStyle textField;
  final TextStyle textFieldError;
  final TextStyle textFieldHint;
  final TextStyle activePrimaryButton;
  final TextStyle inactivePrimatyButton;
  final TextStyle authorizationTitle;
  final TextStyle authorizationSutitle;
  final TextStyle registrationText;
  final TextStyle registrationLinkText;
  final TextStyle authorizationError;
  final TextStyle loginRemember;
  final TextStyle screenSubtitle;

  const _CustomTextTheme({
    required this.defaultError,
    required this.screenTitle,
    required this.textField,
    required this.textFieldError,
    required this.textFieldHint,
    required this.activePrimaryButton,
    required this.inactivePrimatyButton,
    required this.authorizationTitle,
    required this.authorizationSutitle,
    required this.registrationText,
    required this.registrationLinkText,
    required this.authorizationError,
    required this.loginRemember,
    required this.screenSubtitle,
  });

  _CustomTextTheme copyWith({
    TextStyle? defaultError,
    TextStyle? screenTitle,
    TextStyle? textField,
    TextStyle? textFieldError,
    TextStyle? textFieldHint,
    TextStyle? activePrimaryButton,
    TextStyle? inactivePrimatyButton,
    TextStyle? authorizationTitle,
    TextStyle? authorizationSutitle,
    TextStyle? registrationText,
    TextStyle? registrationLinkText,
    TextStyle? authorizationError,
    TextStyle? loginRemember,
    TextStyle? screenSubtitle,
  }) => _CustomTextTheme(
    defaultError: defaultError ?? this.defaultError,
    screenTitle: screenTitle ?? this.screenTitle,
    textField: textField ?? this.textField,
    textFieldError: textFieldError ?? this.textFieldError,
    textFieldHint: textFieldHint ?? this.textFieldHint,
    activePrimaryButton: activePrimaryButton ?? this.activePrimaryButton,
    inactivePrimatyButton: inactivePrimatyButton ?? this.inactivePrimatyButton,
    authorizationTitle: authorizationTitle ?? this.authorizationTitle,
    authorizationSutitle: authorizationSutitle ?? this.authorizationSutitle,
    registrationText: registrationText ?? this.registrationText,
    registrationLinkText: registrationLinkText ?? this.registrationLinkText,
    authorizationError: authorizationError ?? this.authorizationError,
    loginRemember: loginRemember ?? this.loginRemember,
    screenSubtitle: screenSubtitle ?? this.screenSubtitle,
  );

  _CustomTextTheme copyWithDecoration(CustomTextThemeDecoration? decoration) =>
      decoration != null
      ? _CustomTextTheme(
          defaultError: decoration.defaultError ?? defaultError,
          screenTitle: decoration.screenTitle ?? screenTitle,
          textField: decoration.textField ?? textField,
          textFieldError: decoration.textFieldError ?? textFieldError,
          textFieldHint: decoration.textFieldHint ?? textFieldHint,
          activePrimaryButton:
              decoration.activePrimaryButton ?? activePrimaryButton,
          inactivePrimatyButton:
              decoration.inactivePrimatyButton ?? inactivePrimatyButton,
          authorizationTitle:
              decoration.authorizationTitle ?? authorizationTitle,
          authorizationSutitle:
              decoration.authorizationSutitle ?? authorizationSutitle,
          registrationText: decoration.registrationText ?? registrationText,
          registrationLinkText:
              decoration.registrationLinkText ?? registrationLinkText,
          authorizationError:
              decoration.authorizationError ?? authorizationError,
          loginRemember: decoration.loginRemember ?? loginRemember,
          screenSubtitle: decoration.screenSubtitle ?? screenSubtitle,
        )
      : this;

  static CustomTextTheme? lerp(
    CustomTextTheme? a,
    CustomTextTheme? b,
    double t,
  ) {
    if (a == null && b == null) return null;
    if (a == null) return b;
    if (b == null) return a;
    return CustomTextTheme(
      defaultError: TextStyle.lerp(a.defaultError, b.defaultError, t)!,
      screenTitle: TextStyle.lerp(a.screenTitle, b.screenTitle, t)!,
      textField: TextStyle.lerp(a.textField, b.textField, t)!,
      textFieldError: TextStyle.lerp(a.textFieldError, b.textFieldError, t)!,
      textFieldHint: TextStyle.lerp(a.textFieldHint, b.textFieldHint, t)!,
      activePrimaryButton: TextStyle.lerp(
        a.activePrimaryButton,
        b.activePrimaryButton,
        t,
      )!,
      inactivePrimatyButton: TextStyle.lerp(
        a.inactivePrimatyButton,
        b.inactivePrimatyButton,
        t,
      )!,
      authorizationTitle: TextStyle.lerp(
        a.authorizationTitle,
        b.authorizationTitle,
        t,
      )!,
      authorizationSutitle: TextStyle.lerp(
        a.authorizationSutitle,
        b.authorizationSutitle,
        t,
      )!,
      registrationText: TextStyle.lerp(
        a.registrationText,
        b.registrationText,
        t,
      )!,
      registrationLinkText: TextStyle.lerp(
        a.registrationLinkText,
        b.registrationLinkText,
        t,
      )!,
      authorizationError: TextStyle.lerp(
        a.authorizationError,
        b.authorizationError,
        t,
      )!,
      loginRemember: TextStyle.lerp(a.loginRemember, b.loginRemember, t)!,
      screenSubtitle: TextStyle.lerp(a.screenSubtitle, b.screenSubtitle, t)!,
    );
  }
}

extension CustomTextThemeLerp on CustomTextTheme {
  static CustomTextTheme? lerp(
    CustomTextTheme? a,
    CustomTextTheme? b,
    double t,
  ) {
    return _CustomTextTheme.lerp(a, b, t);
  }
}

class CustomTextThemeDecoration {
  final TextStyle? defaultError;
  final TextStyle? screenTitle;
  final TextStyle? textField;
  final TextStyle? textFieldError;
  final TextStyle? textFieldHint;
  final TextStyle? activePrimaryButton;
  final TextStyle? inactivePrimatyButton;
  final TextStyle? authorizationTitle;
  final TextStyle? authorizationSutitle;
  final TextStyle? registrationText;
  final TextStyle? registrationLinkText;
  final TextStyle? authorizationError;
  final TextStyle? loginRemember;
  final TextStyle? screenSubtitle;

  const CustomTextThemeDecoration({
    this.defaultError,
    this.screenTitle,
    this.textField,
    this.textFieldError,
    this.textFieldHint,
    this.activePrimaryButton,
    this.inactivePrimatyButton,
    this.authorizationTitle,
    this.authorizationSutitle,
    this.registrationText,
    this.registrationLinkText,
    this.authorizationError,
    this.loginRemember,
    this.screenSubtitle,
  });
}

extension CustomTextThemeThemeData on ThemeData {
  CustomTextTheme get customTextThemeExtension =>
      this.extension<CustomTextThemeExtension>()!.theme;
}

class CustomTextThemeExtension
    extends ThemeExtension<CustomTextThemeExtension> {
  final CustomTextTheme theme;

  const CustomTextThemeExtension(this.theme);

  @override
  CustomTextThemeExtension copyWith({CustomTextTheme? theme}) {
    return CustomTextThemeExtension(theme ?? this.theme);
  }

  @override
  CustomTextThemeExtension lerp(CustomTextThemeExtension? other, double t) {
    if (other == null) return this;
    return CustomTextThemeExtension(
      CustomTextThemeLerp.lerp(theme, other.theme, t)!,
    );
  }
}
