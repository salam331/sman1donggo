import 'package:get/get.dart';

import '../modules/auth/views/login_view.dart';
import '../modules/auth/views/register_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/admin/bindings/admin_dashboard_binding.dart';
import '../modules/admin/bindings/admin_users_binding.dart';
import '../modules/admin/bindings/admin_user_create_binding.dart';
import '../modules/admin/bindings/admin_user_edit_binding.dart';
import '../modules/admin/views/admin_dashboard_view.dart';
import '../modules/admin/views/admin_users_view.dart';
import '../modules/admin/views/admin_user_create_view.dart';
import '../modules/admin/views/admin_user_edit_view.dart';

class Routes {
  static const LOGIN = '/login';
  static const REGISTER = '/register';
  static const HOME = '/home';
  static const ADMIN_DASHBOARD = '/admin/dashboard';
  static const ADMIN_USERS = '/admin/users';
  static const ADMIN_USERS_CREATE = '/admin/users/create';
  static const ADMIN_USERS_EDIT = '/admin/users/edit/:id';
  static const ADMIN_USER_EDIT = '/admin/users/edit/:id';
  static const ADMIN_CLASSES = '/admin/classes';
  static const ADMIN_ANNOUNCEMENTS = '/admin/announcements';
  static const ADMIN_ANNOUNCEMENTS_CREATE = '/admin/announcements/create';
}

class AppPages {
  AppPages._();

  static const INITIAL = Routes.LOGIN;

  static final routes = [
    GetPage(name: Routes.LOGIN, page: () => LoginView()),
    GetPage(name: Routes.REGISTER, page: () => RegisterView()),
    GetPage(
      name: Routes.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: Routes.ADMIN_DASHBOARD,
      page: () => const AdminDashboardView(),
      binding: AdminDashboardBinding(),
    ),
    GetPage(
      name: Routes.ADMIN_USERS,
      page: () => const AdminUsersView(),
      binding: AdminUsersBinding(),
    ),
    GetPage(
      name: Routes.ADMIN_USERS_CREATE,
      page: () => const AdminUserCreateView(),
      binding: AdminUserCreateBinding(),
    ),
    GetPage(
      name: Routes.ADMIN_USERS_EDIT,
      page: () => const AdminUserEditView(),
      binding: AdminUserEditBinding(),
    ),
  ];
}
