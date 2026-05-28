import 'package:go_router/go_router.dart';
import 'package:quark_note/presentation/screens/screens.dart';

final appRouter = GoRouter(
  initialLocation: "/",
  routes: <RouteBase>[
    GoRoute(
      path: '/',
      name: RootScreen.routeName,
      builder: (context, state) => RootScreen(),
    ),
    GoRoute(
      path: '/folders',
      name: FoldersScreen.routeName,
      builder: (context, state) => FoldersScreen(),
    ),
  ],
);
