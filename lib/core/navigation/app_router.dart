import 'package:go_router/go_router.dart';
import '../../features/onboarding/presentation/pages/login_page.dart';
import '../../features/questionnaire/presentation/pages/skills_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../utils/app_state_manager.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    redirect: (context, state) async {
      // Get the appropriate initial screen based on app state
      final initialScreen = await AppStateManager.getInitialScreen();
      
      // If we're not on the correct screen, redirect
      if (state.matchedLocation != initialScreen) {
        return initialScreen;
      }
      
      // No redirect needed
      return null;
    },
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/questionnaire',
        builder: (context, state) => const SkillsPage(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomePage(),
      ),
    ],
  );
}
