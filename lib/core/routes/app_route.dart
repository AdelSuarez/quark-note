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
    GoRoute(
      path: '/folder-details',
      name: FolderDetailsScreen.routeName,
      builder: (context, state) => FolderDetailsScreen(),
    ),
    GoRoute(
      path: '/note-details',
      name: NoteDetails.routeName,
      builder: (context, state) => NoteDetails(),
    ),

    GoRoute(
      path: '/create-note',
      name: CreateNoteScreen.routeName,
      builder: (context, state) => CreateNoteScreen(),
    ),
  ],
);
