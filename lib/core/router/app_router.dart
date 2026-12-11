import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:withus_app/core/theme/withus_theme.dart';
import 'package:withus_app/features/auth/login_screen.dart';
import 'package:withus_app/features/auth/signup_screen.dart';
import 'package:withus_app/features/chat/chat_screen.dart';
import 'package:withus_app/features/companion/companion_screen.dart';
import 'package:withus_app/features/explore/explore_screen.dart';
import 'package:withus_app/features/profile/profile_screen.dart';
import 'package:withus_app/features/trip/trip_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/companion',
  routes: [
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/signup',
      builder: (context, state) => const SignupScreen(),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return _WithusMainShell(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/companion',
              builder: (context, state) => const CompanionScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/explore',
              builder: (context, state) => const ExploreScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/trip',
              builder: (context, state) => const TripScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/chat',
              builder: (context, state) => const ChatScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              builder: (context, state) => const ProfileScreen(),
            ),
          ],
        ),
      ],
    ),
  ],
);

class _WithusMainShell extends StatelessWidget {
  const _WithusMainShell({required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  static const _tabs = [
    (label: '동행', icon: LucideIcons.users),
    (label: '탐색', icon: LucideIcons.compass),
    (label: '내 여행', icon: LucideIcons.luggage),
    (label: '채팅', icon: LucideIcons.messageCircle),
    (label: '마이', icon: LucideIcons.user),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: WithusColors.surface,
          border: Border(top: BorderSide(color: WithusColors.border)),
        ),
        child: SafeArea(
          top: false,
          child: SizedBox(
            height: 62,
            child: Row(
              children: [
                for (var i = 0; i < _tabs.length; i++)
                  Expanded(
                    child: InkWell(
                      onTap: () => navigationShell.goBranch(
                        i,
                        initialLocation: i == navigationShell.currentIndex,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 18,
                            height: 2.5,
                            margin: const EdgeInsets.only(bottom: 5),
                            decoration: BoxDecoration(
                              color: navigationShell.currentIndex == i
                                  ? WithusColors.ink
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(999),
                            ),
                          ),
                          Icon(
                            _tabs[i].icon,
                            size: 20,
                            color: navigationShell.currentIndex == i
                                ? WithusColors.ink
                                : WithusColors.inkMuted,
                          ),
                          const SizedBox(height: 3),
                          Text(
                            _tabs[i].label,
                            style: TextStyle(
                              fontSize: 10.5,
                              fontWeight: navigationShell.currentIndex == i
                                  ? FontWeight.w800
                                  : FontWeight.w600,
                              color: navigationShell.currentIndex == i
                                  ? WithusColors.ink
                                  : WithusColors.inkMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
