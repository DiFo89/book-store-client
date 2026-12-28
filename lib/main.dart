import 'package:book_store_client/core/config/styles/themes.dart';
import 'package:book_store_client/core/di/get_it_composition_root.dart';
import 'package:book_store_client/core/router/app_router.dart';
import 'package:book_store_client/features/authorization/domain/model/authorization_model.dart';
import 'package:book_store_client/features/authorization/presentation/bloc/authorization_bloc.dart';
import 'package:book_store_client/features/language/domain/model/language_model.dart';
import 'package:book_store_client/features/language/presentation/bloc/language_bloc.dart';
import 'package:book_store_client/features/language/presentation/bloc/language_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';

import 'core/config/constants/project_locales.dart';
import 'core/utils/other_utils.dart';

Future<void> main() async {
  await GetItCompositionRoot().composeDependencies();
  final AuthorizationModel? authorizationModel =
      await OtherUtils.getAuthorizationFromCache();
  final LanguageModel languageModel = await OtherUtils.getLanguageFromCache();
  runApp(
    MainApp(
      languageModel: languageModel,
      authorizationModel: authorizationModel,
    ),
  );
}

class MainApp extends StatelessWidget {
  final AuthorizationModel? authorizationModel;
  final LanguageModel languageModel;

  const MainApp({
    super.key,
    required this.authorizationModel,
    required this.languageModel,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) {
            return GetIt.I<AuthorizationBloc>(param1: authorizationModel);
          },
        ),
        BlocProvider(
          create: (context) {
            return GetIt.I<LanguageBloc>(param1: languageModel);
          },
        ),
      ],
      child: BlocBuilder<LanguageBloc, LanguageState>(
        buildWhen: (previous, current) {
          return current is LanguageStateLoaded;
        },
        builder: (context, languageState) {
          final router = AppRouter(
            authorizationBloc: context.read<AuthorizationBloc>(),
          ).router;
          final languageState =
              context.read<LanguageBloc>().state as LanguageStateLoaded;
          return MaterialApp.router(
            routerConfig: router,
            theme: MyThemes.lightTheme,
            locale: languageState.languageModel!.locale,
            localizationsDelegates: ProjectLocales.localizationDelegates,
            supportedLocales: ProjectLocales.supportedLocales,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(alwaysUse24HourFormat: true),
              child: child as Widget,
            ),
            debugShowCheckedModeBanner: false,
          );
        },
      ),
    );
  }
}
