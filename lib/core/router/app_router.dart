import 'package:book_store_client/core/router/multi_refresh_notifier.dart';
import 'package:book_store_client/features/authorization/presentation/bloc/authorization_bloc.dart';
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
      redirect: (context, state) async {
        if (_authorizationBloc.state.isAuth) {
          return 'auth_screen';
        }
        return null;
      },
      routes: [],
    );
  }
}
