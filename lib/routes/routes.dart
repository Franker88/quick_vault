import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:quick_vault/routes/paths.dart';
import 'package:quick_vault/views/home.dart';

class GoRouteApp {
  static final GoRouter _route = GoRouter(routes: <RouteBase>[
    GoRoute(
        path: PathNames.home,
        builder: (context, state) => const HomeScreen(),
        routes: [
          GoRoute(
            path: PathNames.vaults,
            builder: (context, state) => const SizedBox(),
          ),
          GoRoute(
            path: PathNames.settings,
            builder: (context, state) => const SizedBox(),
          ),
          GoRoute(
            path: PathNames.addVault,
            builder: (context, state) => const SizedBox(),
          ),
          GoRoute(
            path: PathNames.vaultDetails,
            builder: (context, state) => const SizedBox(),
          )
        ])
  ]);

  static GoRouter get router => _route;
}
