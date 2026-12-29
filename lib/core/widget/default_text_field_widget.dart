import 'package:material_ui/material_ui.dart';

import '../extensions/context_extension.dart';
import '../overrides/text_input_formatter.dart';

class TextFieldWidget extends StatelessWidget {
  final String? initText;
  final String? placeholder;
  final void Function(String text)? onChanged;
  final TextInputType keyboardType;
  final int minLines;
  final bool isValid;
  final bool enabled;
  final bool readOnly;
  final MaskTextInputFormatter? formatter;
  final TextEditingController? controller;
  final Widget? suffix;
  final Widget? prefix;
  final VoidCallback? onTap;
  final VoidCallback? onEndEditing;
  final bool obfuscating;
  final String? Function(String? value)? validator;
  final double? width;

  const TextFieldWidget({
    super.key,
    this.initText,
    this.placeholder,
    this.onChanged,
    this.keyboardType = TextInputType.text,
    this.minLines = 1,
    this.enabled = true,
    this.isValid = true,
    this.readOnly = false,
    this.formatter,
    this.controller,
    this.suffix,
    this.onEndEditing,
    this.onTap,
    this.prefix,
    this.obfuscating = false,
    this.width,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: width ?? double.infinity),
      child: Stack(
        alignment: Alignment.centerRight,
        children: [
          TextFormField(
            onTap: onTap,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            keyboardType: keyboardType,
            initialValue: initText,
            controller: controller,
            readOnly: readOnly,
            enabled: enabled,
            onEditingComplete: () {
              if (onEndEditing != null) {
                onEndEditing!();
              }
            },
            validator: (value) {
              if (validator != null) {
                final validatorResult = validator!(value);
                if (validatorResult != null) {
                  return validatorResult;
                }
              }
              if (!isValid) {
                return null;
              }
              if (value == null || value.isEmpty) {
                return 'Обязательное поле';
              }
              if (formatter != null && !formatter!.isFill()) {
                return 'Неверный формат';
              }
              return null;
            },
            inputFormatters: [?formatter],
            onTapOutside: (event) {
              FocusScope.of(context).unfocus();
            },
            obscureText: obfuscating,
            onChanged: onChanged,
            style: context.textStyles.textField,
            showCursor: true,
            minLines: minLines,
            maxLines: minLines,
            cursorErrorColor: context.colors.textFieldError,
            cursorColor: context.colors.textFieldCursor,
            decoration: InputDecoration(
              prefix: prefix,
              //suffixIcon: suffix,
              errorStyle: context.textStyles.textFieldError,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(
                  width: 1,
                  color: context.colors.textFieldUnfocus,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderSide: BorderSide(
                  color: context.colors.textFieldError,
                  width: 2,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(
                  width: 1,
                  color: context.colors.textFieldUnfocus,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(
                  color: context.colors.textFieldFocus,
                  width: 2,
                ),
              ),
              focusColor: context.colors.textFieldFocus,
              fillColor: context.colors.textFieldBackground,
              hintText: placeholder,
              hintStyle: context.textStyles.textFieldHint,
              filled: true,
            ),
          ),
          if (isValid)
            Positioned(
              left: 6,
              top: 0,
              child: SizedBox(
                width: 1,
                height: 1,
                child: OverflowBox(
                  maxHeight: 18,
                  maxWidth: 18,
                  child: Text(
                    '*',
                    style: TextStyle(
                      color: context.colors.textFieldRequiredIcon,
                      height: 1,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
            ),
          if (suffix != null)
            Positioned(top: 6, right: 6, bottom: 6, child: suffix!),
        ],
      ),
    );
  }
}
