import 'package:book_store_client/core/router/multi_refresh_notifier.dart';
import 'package:book_store_client/features/authorization/presentation/bloc/authorization_bloc.dart';
import 'package:book_store_client/features/authorization/presentation/screen/login_screen.dart';
import 'package:book_store_client/features/authorization/presentation/screen/registration_screen.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();

class AppRouter {
  final AuthorizationBloc _authorizationBloc;

  AppRouter({required this._authorizationBloc});

  GoRouter get router {
    final notifier = MultiRefreshNotifier([_authorizationBloc.stream]);
    return GoRouter(
      navigatorKey: _rootNavigatorKey,
      refreshListenable: notifier,
      initialLocation: LoginScreen.routeName,
      redirect: (context, state) async {
        if (state.fullPath == '/login_screen/registration_screen') {
          return null;
        }
        if (_authorizationBloc.state.isAuth) {
          return LoginScreen.routeName;
        }
        return null;
      },
      routes: [
        GoRoute(
          path: LoginScreen.routeName,
          builder: (context, state) {
            return LoginScreen();
          },
          routes: [
            GoRoute(
              path: RegistrationScreen.subRouteName,
              builder: (context, state) {
                return RegistrationScreen();
              },
            ),
          ],
        ),
      ],
    );
  }
}
