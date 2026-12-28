import 'package:book_store_client/core/extensions/context_extension.dart';
import 'package:material_ui/material_ui.dart';

class DefaultCheckBoxWidget extends StatelessWidget {
  final bool value;
  final void Function(bool?) onCheck;
  const DefaultCheckBoxWidget({
    super.key,
    required this.value,
    required this.onCheck,
  });

  @override
  Widget build(BuildContext context) {
    return Checkbox(
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
      visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
      activeColor: context.colors.checkBoxActiveBackground,
      checkColor: context.colors.checkBoxActiveCheck,
      splashRadius: 15,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      fillColor: WidgetStateProperty.resolveWith<Color>((
        Set<WidgetState> states,
      ) {
        if (states.contains(WidgetState.selected)) {
          return context.colors.checkBoxActiveBackground;
        }
        return context.colors.checkBoxInactiveBackground;
      }),
      side: WidgetStateBorderSide.resolveWith((states) {
        bool isSelected = states.contains(WidgetState.selected);
        return BorderSide(
          width: isSelected ? 2.0 : 2,
          color: isSelected
              ? context.colors.checkBoxActiveBorder
              : context.colors.checkBoxInactiveBorder,
          strokeAlign: BorderSide.strokeAlignCenter,
        );
      }),
      value: value,
      onChanged: (value) => onCheck(value),
    );
  }
}
