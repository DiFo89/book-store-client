import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class DefaultTextStyles {
  final String _fontFamily = 'Poppins';
  final Color _thirdColor = const Color.fromARGB(255, 49, 49, 49);
  final Color _mainColor = const Color.fromARGB(255, 22, 22, 22);
  final Color _paleColor = const Color.fromARGB(255, 159, 159, 159);
  final Color _errorColor = const Color.fromARGB(255, 255, 50, 50);
  final Color _invertColor = Colors.white;
  final Color _linkColor = Colors.blue;
  TextStyle get screenTitle => GoogleFonts.getFont(
    _fontFamily,
    fontSize: 20,
    fontWeight: FontWeight.w800,
    color: _mainColor,
  );
  TextStyle get screenSubtitle => GoogleFonts.getFont(
    _fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: _thirdColor,
  );
  TextStyle get defaultError => TextStyle();

  TextStyle get textField => GoogleFonts.getFont(
    _fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: _thirdColor,
  );
  TextStyle get textFieldError => GoogleFonts.getFont(
    _fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: _errorColor,
  );
  TextStyle get textFieldHint => GoogleFonts.getFont(
    _fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: _paleColor,
  );

  TextStyle get activePrimaryButton => GoogleFonts.getFont(
    _fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: _invertColor,
  );
  TextStyle get inactivePrimatyButton => GoogleFonts.getFont(
    _fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: _paleColor,
  );

  TextStyle get authorizationTitle => GoogleFonts.getFont(
    _fontFamily,
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: _thirdColor,
  );
  TextStyle get authorizationSutitle => GoogleFonts.getFont(
    _fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: _paleColor,
  );
  TextStyle get registrationText => GoogleFonts.getFont(
    _fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: _thirdColor,
  );
  TextStyle get registrationLinkText => GoogleFonts.getFont(
    _fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: _linkColor,
    decoration: TextDecoration.underline,
    decorationColor: _linkColor,
  );

  TextStyle get authorizationError => GoogleFonts.getFont(
    _fontFamily,
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: _errorColor,
  );
  TextStyle get loginRemember => GoogleFonts.getFont(
    _fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: _thirdColor,
  );

  TextStyle get orderCardTitle => GoogleFonts.getFont(
    _fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w800,
    color: _mainColor,
  );
  TextStyle get orderCardSubtitle => GoogleFonts.getFont(
    _fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: _thirdColor,
  );
  TextStyle get orderCardStatus => GoogleFonts.getFont(
    _fontFamily,
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: _thirdColor,
  );
  TextStyle get orderCardSumPrice => GoogleFonts.getFont(
    _fontFamily,
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: _thirdColor,
  );
  TextStyle get orderCardItemTitle => GoogleFonts.getFont(
    _fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: _mainColor,
  );
  TextStyle get orderCardItemSubtitle => GoogleFonts.getFont(
    _fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: _thirdColor,
  );
  TextStyle get orderCardItemPriceTitle => GoogleFonts.getFont(
    _fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: _thirdColor,
  );
  TextStyle get orderCardItemPricevalue => GoogleFonts.getFont(
    _fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: _mainColor,
  );
  TextStyle get orderCardItemCount => GoogleFonts.getFont(
    _fontFamily,
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: _thirdColor,
  );
}
