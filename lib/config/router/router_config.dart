import 'package:cuenta/config/router/router_admin.dart';
import 'package:cuenta/config/router/router_public.dart';
import 'package:cuenta/presentation/admin/widgets/layout/layout.dart';
import 'package:cuenta/presentation/public/screens/screens.dart';
import 'package:go_router/go_router.dart';

final appRoute = GoRouter(
  initialLocation: '/home',
  redirect: (context, state) {
    if (state.matchedLocation.startsWith('/admin')) {
      return "/home";
    }
    // Here you can add authentication logic
    return null;
  },
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return Layout(child: child);
      },
      routes: [
        ...routerConfigAdmin.map(
          (e) => GoRoute(path: e.patch, name: e.name, builder: e.screen),
        ),
      ],
    ),
    ...routerPublic.map(
      (e) => GoRoute(path: e.patch, name: e.name, builder: e.screen),
    ),
  ],
  errorBuilder: (context, state) => const HomeScreen(),
);
