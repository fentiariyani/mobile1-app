import 'package:get/get.dart';
import 'package:mobile1/pages/login_page.dart';
import 'package:mobile1/pages/register_page.dart';
import 'package:mobile1/pages/main_page.dart';
import 'package:mobile1/pages/dashboard_page.dart';
import 'package:mobile1/pages/activity_page.dart'; 
import 'package:mobile1/pages/profile_page.dart';

class AppPages {
  static const initial = '/login';

  static final List<GetPage> routes = [
    GetPage(name: '/login', page: () => LoginPage()),
    GetPage(name: '/register', page: () => const RegisterPage()),
    GetPage(name: '/main', page: () => const MainPage()),
    GetPage(name: '/dashboard', page: () => const DashboardPage()),
    GetPage(name: '/activity', page: () => const ActivityPage()), 
    GetPage(name: '/profile', page: () => const ProfilePage()),
  ];
}