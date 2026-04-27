# EChat 聊天软件开发指南（Flutter 前端篇）

欢迎来到 EChat 项目！作为一个类 QQ 的全栈即时通讯项目，前后端分离是标准的现代开发模式。这份指南将带你从零开始，规范化地构建 EChat 的 Flutter 前端。

## 一、 项目概述
* **项目名称**: EChat
* **应用类型**: 跨平台即时通讯 App (类似 QQ/微信)
* **前端技术栈**: Flutter + Dart
* **后端技术栈**: Java + Spring Boot + MyBatis/MyBatis-Plus + Netty/WebSocket
* **数据库**: MySQL (持久化) + Redis (缓存/在线状态)

## 二、 前端技术栈选型

既然你已经开始了一个 Flutter 项目，并且在 `pubspec.yaml` 中引入了一些库，我们在此基础上确定完整的核心技术栈：

* **UI 框架**: Flutter
* **状态管理 & 路由管理**: **GetX** (`get`) - 适合新手，功能强大，包含状态、路由、依赖注入。
* **网络请求 (HTTP)**: **Dio** (`dio`) - 处理常规的 RESTful API 请求（登录、注册、获取历史消息等）。
* **即时通讯 (长连接)**: **web_socket_channel** 或自行封装 TCP/WebSocket - 用于实时收发消息、心跳保活。
* **屏幕适配**: **flutter_screenutil** - 保证在不同尺寸手机上 UI 比例一致。
* **本地存储**: **shared_preferences** (存 Token、简单配置) + **sqflite** 或 **isar** (存本地聊天记录、联系人)。
* **JSON 解析**: **json_annotation** + **json_serializable** - 自动生成模型转换代码。

## 三、 规范项目架构目录 (GetX 模式)

良好的目录结构是项目成功的关键。在 `lib` 目录下，建议采用如下结构：

```text
lib/
│
├── api/                  # 网络请求接口定义
│   ├── api_client.dart   # Dio 封装 (拦截器、统一异常处理)
│   └── apis.dart         # 所有 API 的 URL 常量
│
├── common/               # 公共资源
│   ├── constants/        # 全局常量 (颜色、枚举、配置)
│   ├── theme/            # 主题样式 (亮/暗模式)
│   ├── utils/            # 工具类 (时间格式化、正则校验、加密)
│   └── widgets/          # 全局公共组件 (自定义按钮、Loading、弹窗)
│
├── models/               # 数据模型 (实体类 Entity)
│   ├── user_model.dart
│   └── message_model.dart
│
├── routes/               # 路由管理
│   ├── app_pages.dart    # 页面路由表
│   └── app_routes.dart   # 路由名称常量
│
├── services/             # 全局服务 (伴随 App 生命周期的单例)
│   ├── auth_service.dart # 用户认证服务 (管理 Token)
│   ├── db_service.dart   # 数据库服务
│   └── ws_service.dart   # WebSocket 即时通讯服务 (核心)
│
├── pages/                # 业务页面 (按功能模块划分)
│   ├── login/            
│   │   ├── login_binding.dart    # 依赖注入绑定
│   │   ├── login_controller.dart # 业务逻辑与状态
│   │   └── login_view.dart       # UI 视图
│   ├── home/             # 包含底部导航栏的主页
│   ├── chat/             # 聊天详情页
│   └── contacts/         # 联系人页
│
└── main.dart             # App 入口，初始化服务，配置 GetMaterialApp
```

## 四、 命名规范

遵循 Dart 官方推荐的规范：

1. **文件和文件夹**: 使用**小写+下划线** `snake_case`。
   * ✅ `login_controller.dart`, `user_model.dart`
   * ❌ `LoginController.dart`, `userModel.dart`
2. **类名、枚举名**: 使用**大驼峰** `PascalCase`。
   * ✅ `class LoginPage`, `enum MessageType`
3. **变量、方法、参数**: 使用**小驼峰** `camelCase`。
   * ✅ `String userName`, `void fetchMessageList()`
4. **常量**: 使用**大驼峰前加 `k`** 或 **全大写加下划线**。
   * ✅ `const double kDefaultPadding = 16.0;` 或 `const int MAX_COUNT = 10;`
5. **私有变量/方法**: 仅在文件内部使用的，前面加下划线 `_`。
   * ✅ `String _privateKey`, `void _initData()`

## 五、 前后端接口设计规范 (RESTful API)

虽然你是做前端，但也需要和后端约定好接口规范。

### 1. 统一的返回数据结构 (JSON)
后端所有的 HTTP 请求，无论成功还是失败，都应返回统一的 JSON 格式：

```json
{
  "code": 200,             // 状态码：200成功，401未授权，500服务器错误等
  "message": "登录成功",    // 提示信息 (可直接用于前端 Toast 提示)
  "data": {                // 实际的数据，可以是 Object 或 Array
    "token": "jwt_token_string",
    "userId": "1001",
    "nickname": "Ergo"
  }
}
```
*前端在 `api_client.dart` 中封装一层统一解析，只需把 `data` 抛给业务层，如果是错误码则统一拦截弹窗提示。*

### 2. URL 路径规范
* 使用名词复数，小写，短横线分割。
* 包含 API 版本号。
* GET (获取), POST (创建/提交), PUT (更新), DELETE (删除)。
  * 注册: `POST /api/v1/users/register`
  * 登录: `POST /api/v1/auth/login`
  * 获取好友列表: `GET /api/v1/users/{userId}/friends`
  * 发送消息 (一般走 HTTP 发送离线，走 WS 发送实时，按需设计)

## 六、 Flutter 前端开发具体步骤

作为新手，不要试图一步登天，按照以下阶段循序渐进：

### 阶段一：项目骨架搭建 (你目前所处的阶段)
1. **清理并建目录**: 按照上面的【架构目录】在 `lib` 下建立好各个空文件夹。
2. **配置 GetX 路由**: 
   * 创建 `app_routes.dart` 定义路由字符串 (如 `static const LOGIN = '/login';`)。
   * 创建 `app_pages.dart` 把路由字符串和 Page 绑定。
   * 修改 `main.dart` 中的 `GetMaterialApp`，使用 `initialRoute` 和 `getPages` 替代 `home`。
3. **基础封装**: 封装一个基础的 `Dio` 网络请求类，即使后端还没写好，也可以用 mock 数据或者先搭好架子。

### 阶段二：UI 与静态页面开发
暂时不连接后端，只写界面。
1. **登录/注册页**: 实现输入框、密码可见切换、表单校验、登录按钮加载状态。
2. **主框架页 (Home)**: 使用 `BottomNavigationBar` 实现底部切换栏（消息、联系人、动态）。
3. **消息列表页**: 静态画出类似微信/QQ的消息列表（头像、昵称、最后一条消息、时间、未读红点）。
4. **聊天详情页 (最重要)**: 
   * 输入框区域（文字、表情、加号扩展按钮）。
   * 消息列表滚动区域（左侧别人消息，右侧自己消息，气泡样式）。
5. **联系人页**: 好友列表分组、字母索引。

### 阶段三：网络请求与状态对接
后端 Spring Boot 提供 REST API 后：
1. **使用 Postman/Apifox** 先测试后端接口。
2. **生成 Model**: 根据后端返回的 JSON 生成 Dart Model 类。
3. **对接登录**: 
   * `LoginController` 中调用 API，成功后保存返回的 Token 到本地 (`SharedPreferences`)。
   * 登录成功后路由跳转到首页。
4. **对接其他基础业务**: 获取个人信息、获取好友列表等。

### 阶段四：即时通讯核心 (WebSocket)
这是类 QQ 软件的灵魂：
1. 建立 `WsService` 服务类，App 启动并登录后初始化 WebSocket 连接。
2. **心跳机制**: 每隔一定时间（如 30 秒）向后端发送一个 Ping，后端回复 Pong，防止连接断开。
3. **断线重连**: 监听到网络变化或连接异常断开，尝试按指数退避算法重新连接。
4. **收发消息协议**: 约定好 WebSocket 传输的数据格式（如 JSON 或 Protobuf），包含：消息类型（单聊、群聊、信令）、发送者、接收者、内容等。
5. **消息上屏**: `WsService` 收到消息后，通过 GetX 的事件总线或状态更新，通知聊天页面将消息添加到列表中并滚动到底部。

### 阶段五：本地存储与进阶
* **本地化**: 每次收到消息不仅要在 UI 显示，还要存入本地数据库 (Sqflite)，下次打开 App 优先加载本地历史记录。
* **多媒体**: 接入相机、相册，实现发送图片、语音（需录音插件）功能。图片一般先通过 HTTP 上传到 OSS/服务器获取 URL，再通过 WebSocket 发送包含 URL 的消息。

---

**下一步建议：**
按照上面的【阶段一】和【阶段二】，先把项目的目录结构建好，把路由配置起来，然后专心把 UI 界面画漂亮。当你把静态界面画得差不多了，后端开发的知识你也能逐步跟上。

随时告诉我你需要实现哪个具体的页面或功能，我可以帮你写代码！