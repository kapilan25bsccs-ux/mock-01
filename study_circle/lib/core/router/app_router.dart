import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/auth_screen.dart';
import '../../features/calendar/presentation/calendar_screen.dart';
import '../../features/chat/presentation/group_chat_screen.dart';
import '../../features/circles/presentation/circle_detail_screen.dart';
import '../../features/circles/presentation/circles_screen.dart';
import '../../features/goals/presentation/goals_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/leader/presentation/leader_dashboard_screen.dart';
import '../../features/leaderboard/presentation/leaderboard_screen.dart';
import '../../features/materials/presentation/materials_screen.dart';
import '../../features/notes/presentation/notes_screen.dart';
import '../../features/profile/presentation/profile_screen.dart';
import '../../features/progress/presentation/progress_dashboard_screen.dart';
import '../../features/quiz/presentation/quiz_screen.dart';
import '../../features/rewards/presentation/rewards_screen.dart';
import '../../features/splash/presentation/splash_screen.dart';
import '../../features/subjects/presentation/subjects_screen.dart';
import '../../features/timetable/presentation/timetable_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/auth',
        name: 'auth',
        builder: (context, state) => const AuthScreen(),
      ),
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/circles',
        name: 'circles',
        builder: (context, state) => const CirclesScreen(),
      ),
      GoRoute(
        path: '/circles/:id',
        name: 'circle-detail',
        builder: (context, state) => CircleDetailScreen(
          circleId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: '/circles/:id/chat',
        name: 'circle-chat',
        builder: (context, state) => GroupChatScreen(
          circleId: state.pathParameters['id']!,
        ),
      ),
      GoRoute(
        path: '/subjects',
        name: 'subjects',
        builder: (context, state) => const SubjectsScreen(),
      ),
      GoRoute(
        path: '/notes',
        name: 'notes',
        builder: (context, state) => const NotesScreen(),
      ),
      GoRoute(
        path: '/materials',
        name: 'materials',
        builder: (context, state) => const MaterialsScreen(),
      ),
      GoRoute(
        path: '/quiz',
        name: 'quiz',
        builder: (context, state) => const QuizScreen(),
      ),
      GoRoute(
        path: '/goals',
        name: 'goals',
        builder: (context, state) => const GoalsScreen(),
      ),
      GoRoute(
        path: '/timetable',
        name: 'timetable',
        builder: (context, state) => const TimetableScreen(),
      ),
      GoRoute(
        path: '/calendar',
        name: 'calendar',
        builder: (context, state) => const CalendarScreen(),
      ),
      GoRoute(
        path: '/progress',
        name: 'progress',
        builder: (context, state) => const ProgressDashboardScreen(),
      ),
      GoRoute(
        path: '/leaderboard',
        name: 'leaderboard',
        builder: (context, state) => const LeaderboardScreen(),
      ),
      GoRoute(
        path: '/rewards',
        name: 'rewards',
        builder: (context, state) => const RewardsScreen(),
      ),
      GoRoute(
        path: '/leader',
        name: 'leader',
        builder: (context, state) => const LeaderDashboardScreen(),
      ),
      GoRoute(
        path: '/profile',
        name: 'profile',
        builder: (context, state) => const ProfileScreen(),
      ),
    ],
  );
});
