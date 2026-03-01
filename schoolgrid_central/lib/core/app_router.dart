import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../features/auth/role_selection_screen.dart';
import '../features/teacher/teacher_home_screen.dart';
import '../features/teacher/teacher_history_screen.dart';
import '../features/teacher/teacher_profile_screen.dart';

class TeacherMainLayout extends StatefulWidget {
  final Widget child;
  const TeacherMainLayout({super.key, required this.child});

  @override
  State<TeacherMainLayout> createState() => _TeacherMainLayoutState();
}

class _TeacherMainLayoutState extends State<TeacherMainLayout> {
  int _currentIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
    switch (index) {
      case 0:
        context.go('/teacher-home');
        break;
      case 1:
        context.go('/teacher-history');
        break;
      case 2:
        context.go('/teacher-profile');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: widget.child,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onItemTapped,
        selectedItemColor: const Color(0xFF2563EB),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home', activeIcon: Icon(Icons.home)),
          BottomNavigationBarItem(icon: Icon(Icons.history_outlined), label: 'History', activeIcon: Icon(Icons.history)),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile', activeIcon: Icon(Icons.person)),
        ],
      ),
    );
  }
}

final GoRouter appRouter = GoRouter(
  initialLocation: '/auth',
  routes: [
    GoRoute(
      path: '/auth',
      builder: (context, state) => const RoleSelectionScreen(),
    ),
    ShellRoute(
      builder: (context, state, child) {
        return TeacherMainLayout(child: child);
      },
      routes: [
        GoRoute(
          path: '/teacher-home',
          builder: (context, state) => const TeacherHomeScreen(),
        ),
        GoRoute(
          path: '/teacher-history',
          builder: (context, state) => const TeacherHistoryScreen(),
        ),
        GoRoute(
          path: '/teacher-profile',
          builder: (context, state) => const TeacherProfileScreen(),
        ),
      ],
    ),
  ],
);
