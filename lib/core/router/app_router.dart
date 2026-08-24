import 'package:flutter/material.dart';
import '../../presentation/notifications/notifications_page.dart';
import '../../presentation/shared/widgets/root_nav_scaffold.dart';

/// Kept intentionally simple (Navigator 1.0 + named routes) since the
/// assignment's nav needs are shallow: one bottom-nav shell plus a couple
/// of pushed full-screen routes. Swap for go_router/auto_route if the
/// interview panel specifically wants to see declarative routing.
class AppRouter {
  AppRouter._();

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/notifications':
        return MaterialPageRoute(builder: (_) => const NotificationsPage());
      case '/':
      default:
        return MaterialPageRoute(builder: (_) => const RootNavScaffold());
    }
  }
}
