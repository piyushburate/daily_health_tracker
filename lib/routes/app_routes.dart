import 'package:get/get.dart';
import '../views/login_view.dart';
import '../views/home_view.dart';
import '../views/logs_view.dart';

class AppRoutes {
  static const login = '/login';
  static const home = '/home';
  static const logs = '/logs';

  static final routes = [
    GetPage(name: login, page: () => LoginView()),
    GetPage(name: home, page: () => HomeView()),
    GetPage(name: logs, page: () => LogsView()),
  ];
}
