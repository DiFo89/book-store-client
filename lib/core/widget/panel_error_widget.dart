import 'package:material_ui/material_ui.dart';

import '../config/constants/style_constants.dart';
import '../extensions/context_extension.dart';

class PanelErrorWidget extends StatelessWidget {
  final String message;
  const new({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: context.colors.authorizationErrorBackground,
      ),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(
              Icons.info_outline,
              size: 18,
              color: context.colors.authorizationErrorIcon,
            ),
            gapW16,
            Text(message, style: context.textStyles.authorizationError),
          ],
        ),
      ),
    );
  }
}
