import 'package:material_ui/material_ui.dart';

import '../extensions/context_extension.dart';

class PrimaryButtonWidget extends StatelessWidget {
  final String text;
  final EdgeInsets margin;
  final Future<void> Function() onPressed;
  final TextStyle textStyle;
  final double borderRadius;
  final bool isLoading;

  const PrimaryButtonWidget({
    super.key,
    this.margin = const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
    required this.text,
    required this.textStyle,
    required this.onPressed,
    this.borderRadius = 16,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: isLoading
          ? null
          : () async {
              await onPressed();
            },
      style: TextButton.styleFrom(
        backgroundColor: context.colors.primaryButtonBackground,
        overlayColor: context.colors.primaryButtonOverlay,
        disabledBackgroundColor: context.colors.inactivePrimaryButtonBackground,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        padding: EdgeInsets.zero,
        minimumSize: Size.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
      ),
      child: Padding(
        padding: margin,
        child: Text(text, style: textStyle),
      ),
    );
  }
}
