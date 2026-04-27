// 依赖注入与绑定

import 'package:echat_frontend/pages/login/login_controller.dart';
import 'package:get/instance_manager.dart';

class LoginBinding extends Bindings {
  @override
  void dependencies() {
    //懒加载注入Controller， 只有用到它的时候才会真正实例化
    Get.lazyPut<LoginController>(() => LoginController());
  }
}
