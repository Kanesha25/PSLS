import 'package:go_router/go_router.dart';
import '../features/auth/presentation/login_screen.dart';
import '../features/dashboard/presentation/dashboard_screen.dart';
import '../features/incident/presentation/screens/incident_screens_placeholder.dart';
import '../features/common_screens_placeholder.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => LoginScreen()),
    GoRoute(path: '/dashboard', builder: (context, state) => const DashboardScreen()),
    GoRoute(path: '/my-reports', builder: (context, state) => const MyReportsScreen()),
    GoRoute(path: '/notifications', builder: (context, state) => const NotificationsScreen()),
    GoRoute(path: '/settings', builder: (context, state) => const SettingsScreen()),
    
    // Incident Flow
    GoRoute(path: '/incident/step1', builder: (context, state) => const Step1CategoryScreen()),
    GoRoute(path: '/incident/step2', builder: (context, state) => const Step2SubcategoryScreen()),
    GoRoute(path: '/incident/step3', builder: (context, state) => const Step3DetailsScreen()),
    GoRoute(path: '/incident/step4', builder: (context, state) => const Step4ReporterScreen()),
    GoRoute(path: '/incident/step5', builder: (context, state) => const Step5ReviewScreen()),
  ],
);
