import 'package:book_store_client/core/config/constants/style_constants.dart';
import 'package:book_store_client/core/extensions/context_extension.dart';
import 'package:book_store_client/core/widget/screen_bound_widget.dart';
import 'package:book_store_client/core/widget/screen_header_widget.dart';
import 'package:book_store_client/features/profile/presentation/widget/profile_edit_form_widget.dart';
import 'package:material_ui/material_ui.dart';

class ProfileScreen extends StatelessWidget {
  static String subRouteName = 'profile_screen';
  static String routeName = '/$subRouteName';

  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.colors.scaffoldBackground,
      body: ScreenBoundWidget(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            ScreenHeaderWidget(
              title: context.localization.profileScreenTitle,
              subtitle: context.localization.profileScreenSubtitle,
            ),
            gapH16,
            Expanded(
              child: Container(
                clipBehavior: Clip.antiAliasWithSaveLayer,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: context.colors.panelBackground,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: ProfileEditFormWidget(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
