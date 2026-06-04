import 'package:go_router/go_router.dart';

import '../../data/models/user_model.dart';

import '../../features/auth/login_screen.dart';
import '../../features/navigations/main_navigation_screen.dart';

import 'app_routes.dart';

final GoRouter appRouter = GoRouter(

  initialLocation:
      AppRoutes.login,

  routes: [

    GoRoute(

      path: AppRoutes.login,

      builder: (context, state) {

        return const LoginScreen();
      },
    ),

    GoRoute(

      path:
          AppRoutes.mainNavigation,

      builder: (context, state) {

        final user =
            state.extra
                as UserModel;

        return MainNavigationScreen(
          user: user,
        );
      },
    ),
  ],
);