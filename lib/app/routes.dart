import 'package:flutter/material.dart';
import '../pages/core/home_page.dart';
import '../pages/core/event_page.dart';
import '../pages/profile/create_event_page.dart';
import '../pages/profile/profile_page.dart';
import '../pages/auth/login_page.dart';
import '../pages/auth/signup_page.dart';
import '../pages/profile/settings_page.dart';
import '../pages/core/notification_page.dart';
import '../pages/core/search_page.dart';
import '../pages/profile/friends_page.dart';
import '../pages/profile/edit_event_page.dart';
import '../pages/profile/edit_profile_page.dart';
import '../models/event_model.dart';

class AppRoutes {
  // Route names (avoid string duplication everywhere)
  static const String home = '/';
  static const String event = '/event';
  static const String createEvent = '/create-event';
  static const String profile = '/profile';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String settings = '/settings';
  static const String notification = '/notification';
  static const String search = '/search';
  static const String friends = '/friends';
  static const String editEvent = '/edit-event';
  static const String editProfile = '/edit-profile';

  // Handles navigation based on route name
  static Route<dynamic> generateRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => const HomePage());

      case event:
        final arg = routeSettings.arguments;
        if (arg is String) {
          return MaterialPageRoute(builder: (_) => EventPage(eventId: arg));
        }
        if (arg is Event) {
          return MaterialPageRoute(builder: (_) => EventPage(initialEvent: arg));
        }
        return MaterialPageRoute(builder: (_) => const EventPage());

      case createEvent:
        return MaterialPageRoute(builder: (_) => const CreateEventPage());

      case profile:
        return MaterialPageRoute(builder: (_) => const ProfilePage());
      case login:
        return MaterialPageRoute(builder: (_) => const LoginPage());
      case signup:
        return MaterialPageRoute(builder: (_) => const SignupPage());
      case settings:
        return MaterialPageRoute(builder: (_) => const SettingsPage());
      case notification:
        return MaterialPageRoute(builder: (_) => const NotificationsPage());
      case search:
        return MaterialPageRoute(builder: (_) => const SearchPage());
      case friends:
        return MaterialPageRoute(builder: (_) => const FriendsPage());
      case editEvent:
        final arg = routeSettings.arguments;
        if (arg is Event) {
          return MaterialPageRoute(builder: (_) => EditEventPage(event: arg));
        }
        return MaterialPageRoute(
          builder: (_) => const Scaffold(body: Center(child: Text('Missing event'))),
        );
      case editProfile:
        return MaterialPageRoute(builder: (_) => const EditProfilePage());
      default:
        // Fallback if route not found
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Page not found'))),
        );
    }
  }
}
