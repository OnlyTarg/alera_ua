import 'package:alera_ua/common/di/service_locator.dart';
import 'package:alera_ua/common/router/router_paths.dart';
import 'package:alera_ua/features/alerts/presentation/home/home_screen.dart';
import 'package:alera_ua/features/alerts/presentation/map/bloc/alerts_map_cubit.dart';
import 'package:alera_ua/features/alerts/presentation/map/map_screen.dart';
import 'package:alera_ua/features/alerts/presentation/region/bloc/region_cubit.dart';
import 'package:alera_ua/features/alerts/presentation/region/region_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
          builder: (context, state) => BlocProvider(
            create: (_) => sl<AlertsMapCubit>()..loadActiveAlerts(),
            child: MapScreen(),
          ),
        ),
        GoRoute(
          name: RouterPaths.region,
          path: RouterPaths.region,
          builder: (context, state) => BlocProvider(
            create: (context) => sl<RegionCubit>(),
            child: RegionScreen(),
          ),
        ),
      ],
    ),
  ],
);
