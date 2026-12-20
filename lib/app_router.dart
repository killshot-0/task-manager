import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import 'screens/task_list/task_list_screen.dart';
import 'screens/add_task/add_task_screen.dart';
import 'screens/edit_task/edit_task_screen.dart';
import 'screens/main_navigation/main_navigarion_screen.dart';


final appRouter = GoRouter(
  initialLocation: '/tasks',
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return MainNavigationScreen(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/tasks',
              builder: (context, state) => const TaskListScreen(),
            )
          ]
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/completed',
              builder: (context, state) => const TaskListScreen(completed: true),
            )
          ]
        ),
      ]
    ),
    GoRoute(
      path: '/tasks/add',
      builder: (context, state) => const AddTaskScreen(),
    ),
    GoRoute(
      path: '/tasks/:id/edit',
      builder: (context, state) => EditTaskScreen(taskId: state.pathParameters['id']!),
    ),
  ]
);