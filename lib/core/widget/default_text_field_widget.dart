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
              if (!isValid) {
                return null;
              }
              if (value == null || value.isEmpty) {
                return '';
              }
              if (formatter != null && !formatter!.isFill()) {
                return '';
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
              errorStyle: const TextStyle(height: 0, fontSize: 0),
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
          if (suffix != null)
            Positioned(top: 6, right: 6, bottom: 6, child: suffix!),
        ],
      ),
    );
  }
}
