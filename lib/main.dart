// lib/main.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'routes/app_pages.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // 必须改为 GetMaterialApp
    return GetMaterialApp(
      title: 'EChat',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),

      // 核心配置：使用 GetX 的路由系统
      initialRoute: AppPages.INITIAL, // 告诉 App 启动时找哪个路径
      getPages: AppPages.routes, // 把路由表丢进去
    );
  }
}
