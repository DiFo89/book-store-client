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

  CustomTextTheme copyWith({TextStyle? defaultError, TextStyle? screenTitle}) =>
      throw _CustomTextThemePrivateConstructorUsedError;

  CustomTextTheme copyWithDecoration(CustomTextThemeDecoration? decoration) =>
      throw _CustomTextThemePrivateConstructorUsedError;
}

class _CustomTextTheme implements CustomTextTheme {
  final TextStyle defaultError;
  final TextStyle screenTitle;

  const _CustomTextTheme({
    required this.defaultError,
    required this.screenTitle,
  });

  _CustomTextTheme copyWith({
    TextStyle? defaultError,
    TextStyle? screenTitle,
  }) => _CustomTextTheme(
    defaultError: defaultError ?? this.defaultError,
    screenTitle: screenTitle ?? this.screenTitle,
  );

  _CustomTextTheme copyWithDecoration(CustomTextThemeDecoration? decoration) =>
      decoration != null
      ? _CustomTextTheme(
          defaultError: decoration.defaultError ?? defaultError,
          screenTitle: decoration.screenTitle ?? screenTitle,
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

  const CustomTextThemeDecoration({this.defaultError, this.screenTitle});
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
