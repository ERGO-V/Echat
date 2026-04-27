//页面路由表

import 'package:echat_frontend/pages/login/login_binding.dart';
import 'package:echat_frontend/pages/login/login_view.dart';
import 'package:echat_frontend/routes/app_routes.dart';
import 'package:get/get_navigation/src/routes/get_route.dart';

abstract class AppPages {
  //定义初始路由 App一打开就进入登录页
  static const INITIAL = AppRoutes.LOGIN;

  //定义所有页面的页面配置表
  static final routes = [
    GetPage(
      name: AppRoutes.LOGIN,
      page: () => const LoginPage(),
      binding: LoginBinding(),
    ),
  ];
}
