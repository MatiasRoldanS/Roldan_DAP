import 'package:go_router/go_router.dart';
import '../../screen/login_screen.dart';
import '../../screen/home_screen.dart';


final GoRouter appRouter = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(path: '/login', builder: (context, state) => const login_screen()),
    GoRoute(path: '/home', builder: (context, state) => const home_screen()),
  ],
);
