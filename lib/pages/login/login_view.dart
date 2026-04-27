import 'package:echat_frontend/pages/login/login_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';

class LoginPage extends GetView<LoginController> {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("登录")),
      body: Center(
        child: Column(
          children: [
            Obx(
              () =>
                  Text(controller.isPasswordVisible.value ? "密码已显示" : "密码已隐藏"),
            ),
            
            TextField(),
            TextField(),
          ],
        ),
      ),
    );
  }
}
