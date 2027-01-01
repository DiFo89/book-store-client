import 'package:book_store_client/core/extensions/context_extension.dart';
import 'package:material_ui/material_ui.dart';

Widget gapW24 = SizedBox(width: 24);
Widget gapW16 = SizedBox(width: 16);
Widget gapW8 = SizedBox(width: 8);
Widget gapW4 = SizedBox(width: 4);

Widget gapH24 = SizedBox(height: 24);
Widget gapH16 = SizedBox(height: 16);
Widget gapH8 = SizedBox(height: 8);
Widget gapH4 = SizedBox(height: 4);

Widget verticalSeparator(BuildContext context) => Container(
  width: 1,
  height: double.infinity,
  color: context.colors.separator,
);

Widget horizontalSeparator(BuildContext context) => Container(
  width: double.infinity,
  height: 1,
  color: context.colors.separator,
);
