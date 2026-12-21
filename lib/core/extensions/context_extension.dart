import 'package:book_store_client/core/config/styles/colors/theme_colors.dart';
import 'package:book_store_client/core/config/styles/text/theme_text_styles.dart';
import 'package:material_ui/material_ui.dart';

import '../../generated/app_localizations.dart';

extension ContextExtension on BuildContext {
  AppLocalizations get localization => AppLocalizations.of(this);
  CustomTextThemeExtension get textStyles =>
      Theme.of(this).extension<CustomTextThemeExtension>()!;

  CustomColorThemeExtension get colors =>
      Theme.of(this).extension<CustomColorThemeExtension>()!;
}
