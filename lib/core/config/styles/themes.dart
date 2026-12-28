import 'package:book_store_client/core/config/styles/text/theme_text_styles.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'colors/theme_colors.dart';

part 'colors/color_schemes.dart';
part 'text/text_schemes.dart';

class MyThemes {
  static ThemeData get lightTheme {
    CustomColorThemeExtension colors = CustomColorTheme.defaults;
    CustomTextThemeExtension textStyles = CustomTextTheme.defaults;
    return ThemeData(
      extensions: [colors, textStyles],
      fontFamily: 'Raleway',
      colorScheme: ColorSchemes.lightScheme,
      textTheme: TextSchemes.defaultTextTheme,
      scaffoldBackgroundColor: colors.theme.scaffoldBackground,
      cardColor: const Color.fromRGBO(33, 182, 255, 1),
      appBarTheme: AppBarTheme(
        systemOverlayStyle: SystemUiOverlayStyle(
          systemNavigationBarIconBrightness: Brightness.dark,
          statusBarIconBrightness: Brightness.dark,
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.black),
        actionsIconTheme: const IconThemeData(color: Colors.black),
        titleTextStyle: textStyles.theme.screenTitle,
      ),
    );
  }
}
