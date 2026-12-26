import 'package:connect/controller/forget_password_controller.dart';
import 'package:connect/routes/app_routes.dart';
import 'package:connect/views/auth/forget_password_page.dart';
import 'package:connect/views/auth/login_page.dart';
import 'package:connect/views/auth/register_page.dart';
import 'package:connect/views/auth/splash_page.dart';
import 'package:get/get.dart';

class AppPage {
  static const initial = AppRoutes.splash;
  static final routes = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashPage(),
      // binding: BindingsBuilder((){Get.put(SplashController());}),
    ),

    GetPage(
      name: AppRoutes.login,
      page: () => const LoginPage(),
      // binding: BindingsBuilder((){
      //   Get.put(LoginController());
      // }),
    ),
    GetPage(
      name: AppRoutes.register,
      page: () => const RegisterPage(),
      // binding: BindingsBuilder((){
      //   Get.put(RegisterController());
      // }),
    ),
    GetPage(
      name: AppRoutes.forgetPassWord,
      page: () => const ForgetPasswordPage(),
      binding: BindingsBuilder(() {
        Get.put(ForgetPasswordController());
      }),
    ),
    // GetPage(name: AppRoutes.changePassword, page:() => const ChangePasswordPage(),binding: BindingsBuilder((){
    //   Get.put(ChangePasswordController());
    // }), ),
    // GetPage(name: AppRoutes.profile, page:() => const ProfilePage(),binding: BindingsBuilder((){
    //   Get.put(ProfileController());
    // }), ),
    // GetPage(name: AppRoutes.chat, page:() => const ChatPage(),binding: BindingsBuilder((){
    //   Get.put(ChatController());
    // }), ),
    // GetPage(name: AppRoutes.userList, page:() => const UserListPage(),binding: BindingsBuilder((){
    //   Get.put(UserListController());
    // }), ),
    // GetPage(name: AppRoutes.privacy, page:() => const PrivacyPage(),binding: BindingsBuilder((){
    //   Get.put(PrivacyController());
    // }), ),
    // GetPage(name: AppRoutes.friend, page:() => const FriendPage(),binding: BindingsBuilder((){
    //   Get.put(FriendController());
    // }), ),
    // GetPage(name: AppRoutes.friendRequest, page:() => const FriendRequestPage(),binding: BindingsBuilder((){
    //   Get.put(FriendRequestController());
    // }), ),
    // GetPage(name: AppRoutes.notification, page:() => const NotificationPage(),binding: BindingsBuilder((){
    //   Get.put(NotificationController());
    // }), ),
  ];
}
