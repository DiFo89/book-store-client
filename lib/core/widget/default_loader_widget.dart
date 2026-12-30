import 'package:book_store_client/core/extensions/context_extension.dart';
import 'package:material_ui/material_ui.dart';

class DefaultLoaderWidget extends StatelessWidget {
  final double size;
  const new({super.key, this.size = 20});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CircularProgressIndicator(color: context.colors.primary),
    );
  }
}
