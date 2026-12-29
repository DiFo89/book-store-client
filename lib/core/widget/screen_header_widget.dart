import 'package:book_store_client/core/config/constants/style_constants.dart';
import 'package:book_store_client/core/extensions/context_extension.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class ScreenHeaderWidget extends StatelessWidget {
  final String title;
  final String subtitle;

  const new({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (context.canPop()) ...[
          Container(
            clipBehavior: Clip.antiAliasWithSaveLayer,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(blurRadius: 5, color: context.colors.baseShadow),
              ],
              color: context.colors.screenBackButtonBackground,
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                hoverColor: context.colors.screenBackButtonHover,
                onTap: () {
                  context.pop();
                },
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Icon(
                    Icons.arrow_back,
                    color: context.colors.screenBackButtonIcon,
                    size: 18,
                  ),
                ),
              ),
            ),
          ),
          gapW16,
          Flexible(
            fit: FlexFit.loose,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: context.textStyles.screenTitle),
                gapH8,
                Text(subtitle, style: context.textStyles.screenSubtitle),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
