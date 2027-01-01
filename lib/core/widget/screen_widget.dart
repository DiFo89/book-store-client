import 'package:book_store_client/core/config/constants/style_constants.dart';
import 'package:book_store_client/core/extensions/context_extension.dart';
import 'package:book_store_client/core/widget/screen_bound_widget.dart';
import 'package:book_store_client/core/widget/screen_header_widget.dart';
import 'package:material_ui/material_ui.dart';

class ScreenWidget extends StatelessWidget {
  final Widget child;
  final String title;
  final String subtitle;

  const new({
    super.key,
    required this.title,
    required this.subtitle,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.scaffoldBackground,
      body: ScreenBoundWidget(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ScreenHeaderWidget(title: title, subtitle: subtitle),
              gapH16,
              Flexible(fit: FlexFit.loose, child: child),
            ],
          ),
        ),
      ),
    );
  }
}
