import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../pages/home/home_page.dart';
import 'routes_path.dart';

/// Root navigator key: helpers outside the widget tree (toast, dialogs)
/// take their context from here.
final rootNavigatorKey = GlobalKey<NavigatorState>();

final router = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: RoutesPath.home,
  routes: [
    GoRoute(path: RoutesPath.home, builder: (_, _) => const HomePage()),
  ],
);
