import 'package:advance_flutter_getx/bindigs/user_binding.dart';
import 'package:advance_flutter_getx/middle_wares/user_middleware.dart';
import 'package:advance_flutter_getx/routes/routes.dart';
import 'package:advance_flutter_getx/user/add_user_page.dart';
import 'package:advance_flutter_getx/user/login_page.dart';
import 'package:get/get.dart';

import '../user/user_list_view.dart';

class AppRoutes {
  static var routes = [
    GetPage(
      name: Routes.homeRoute,
      page: () => UserListView(),
      binding: UserBinding(),
    ),
    GetPage(name: Routes.loginRoute, page: () => LoginPage()),
    GetPage(
      name: Routes.addUserRoute,
      page: () => AddUserPage(),
      binding: UserBinding(),
      middlewares: [UserMiddleware()],
    ),
  ];
}
