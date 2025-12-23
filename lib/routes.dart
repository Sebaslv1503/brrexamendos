import 'pages/login_page.dart';
import 'pages/home_page.dart';
import 'pages/users_page.dart';
import 'pages/profile_page.dart';
import 'pages/notifications_page.dart';

final appRoutes = {
  '/': (_) => const LoginPage(),
  '/home': (_) => const HomePage(),
  '/users': (_) => const UsersPage(),
  '/profile': (_) => const ProfilePage(),
  '/notifications': (_) =>
  const NotificationsPage(),
};
