part of 'go_router.exp.dart';

final goNavigatorKey = GlobalKey<NavigatorState>();

final goRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.homeRoute,
    navigatorKey: goNavigatorKey,
    debugLogDiagnostics: true,

    routes: <RouteBase>[
      GoRoute(path: AppRoutes.homeRoute, name: CartView.name, builder: (_, __) => const CartView()),
      GoRoute(path: AppRoutes.login, name: LoginView.name, builder: (_, __) => const LoginView()),
    ],
  );
});
