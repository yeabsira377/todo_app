import 'package:go_router/go_router.dart';

import '../screens/home_screen.dart';
import '../screens/task_form_screen.dart';

final appRouter = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/todo/new',
      builder: (context, state) => const TaskFormScreen(),
    ),
    GoRoute(
      path: '/todo/:id',
      builder: (context, state) => TaskFormScreen(
        todoId: state.pathParameters['id'],
      ),
    ),
  ],
);
