import 'package:ar_flutter_v1/app/router/app_route_names.dart';
import 'package:ar_flutter_v1/app/router/app_route_paths.dart';
import 'package:ar_flutter_v1/features/ar/ui/pages/ar_home_page.dart';
import 'package:go_router/go_router.dart';

final GoRouter goRouter = GoRouter(
  initialLocation: AppRoutePaths.homePath,
  routes: [
    GoRoute(
      path: AppRoutePaths.homePath,
      name: AppRouteNames.home,
      builder: (context, state) => ArHomePage(),
    ),
  ],
);
