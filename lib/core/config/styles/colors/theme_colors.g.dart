// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'theme_colors.dart';

// **************************************************************************
// ThemeExtensionGenerator
// **************************************************************************

// ignore_for_file: invalid_null_aware_operator, unnecessary_this, prefer_const_constructors, unnecessary_const, prefer_const_literals_to_create_immutables, avoid_redundant_argument_values
final _CustomColorThemePrivateConstructorUsedError = UnsupportedError(
  "It seems like you constructed your class using `CustomColorTheme._()`. This constructor is only meant to be used by themeExtended and you are not supposed to need it nor use it.",
);

mixin _$CustomColorTheme {
  Color get scaffoldBackground =>
      throw _CustomColorThemePrivateConstructorUsedError;
  Color get dialogBackground =>
      throw _CustomColorThemePrivateConstructorUsedError;

  CustomColorTheme copyWith({
    Color? scaffoldBackground,
    Color? dialogBackground,
  }) => throw _CustomColorThemePrivateConstructorUsedError;

  CustomColorTheme copyWithDecoration(CustomColorThemeDecoration? decoration) =>
      throw _CustomColorThemePrivateConstructorUsedError;
}

class _CustomColorTheme implements CustomColorTheme {
  final Color scaffoldBackground;
  final Color dialogBackground;

  const _CustomColorTheme({
    required this.scaffoldBackground,
    required this.dialogBackground,
  });

  _CustomColorTheme copyWith({
    Color? scaffoldBackground,
    Color? dialogBackground,
  }) => _CustomColorTheme(
    scaffoldBackground: scaffoldBackground ?? this.scaffoldBackground,
    dialogBackground: dialogBackground ?? this.dialogBackground,
  );

  _CustomColorTheme copyWithDecoration(
    CustomColorThemeDecoration? decoration,
  ) => decoration != null
      ? _CustomColorTheme(
          scaffoldBackground:
              decoration.scaffoldBackground ?? scaffoldBackground,
          dialogBackground: decoration.dialogBackground ?? dialogBackground,
        )
      : this;

  static CustomColorTheme? lerp(
    CustomColorTheme? a,
    CustomColorTheme? b,
    double t,
  ) {
    if (a == null && b == null) return null;
    if (a == null) return b;
    if (b == null) return a;
    return CustomColorTheme(
      scaffoldBackground: Color.lerp(
        a.scaffoldBackground,
        b.scaffoldBackground,
        t,
      )!,
      dialogBackground: Color.lerp(a.dialogBackground, b.dialogBackground, t)!,
    );
  }
}

extension CustomColorThemeLerp on CustomColorTheme {
  static CustomColorTheme? lerp(
    CustomColorTheme? a,
    CustomColorTheme? b,
    double t,
  ) {
    return _CustomColorTheme.lerp(a, b, t);
  }
}

class CustomColorThemeDecoration {
  final Color? scaffoldBackground;
  final Color? dialogBackground;

  const CustomColorThemeDecoration({
    this.scaffoldBackground,
    this.dialogBackground,
  });
}

extension CustomColorThemeThemeData on ThemeData {
  CustomColorTheme get customColorThemeExtension =>
      this.extension<CustomColorThemeExtension>()!.theme;
}

class CustomColorThemeExtension
    extends ThemeExtension<CustomColorThemeExtension> {
  final CustomColorTheme theme;

  const CustomColorThemeExtension(this.theme);

  @override
  CustomColorThemeExtension copyWith({CustomColorTheme? theme}) {
    return CustomColorThemeExtension(theme ?? this.theme);
  }

  @override
  CustomColorThemeExtension lerp(CustomColorThemeExtension? other, double t) {
    if (other == null) return this;
    return CustomColorThemeExtension(
      CustomColorThemeLerp.lerp(theme, other.theme, t)!,
    );
  }
}
