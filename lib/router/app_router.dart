import 'package:alera_ua/features/alerts/presentation/home/home_screen.dart';
import 'package:alera_ua/features/alerts/presentation/map/map_screen.dart';
import 'package:alera_ua/router/router_paths.dart';
import 'package:go_router/go_router.dart';

final appRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => HomeScreen(),
      routes: [
        GoRoute(
          name: RouterPaths.map,
          path: RouterPaths.map,
          builder: (context, state) => MapScreen(),
        ),
        GoRoute(
          name: RouterPaths.region,
          path: RouterPaths.region,
          builder: (context, state) => MapScreen(),
        ),
      ],
    ),
  ],
);
