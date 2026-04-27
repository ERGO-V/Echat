// 登录逻辑

import 'package:get/state_manager.dart';

class LoginController extends GetxController {
  // 密码是否可见的状态值
  var isPasswordVisible = false.obs;

  //切换密码可见性的方法
  void togglePasswordVisibility() {
    isPasswordVisible.value = !isPasswordVisible.value;
  }



  //登录逻辑
  void login(){

  }


}
