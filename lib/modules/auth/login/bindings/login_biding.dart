
import 'package:civic_voice/data/providers/auth_provider.dart';
import 'package:civic_voice/modules/auth/login/controller/login_controller.dart';
import 'package:get/get.dart';

class LoginBiding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<LoginController>(()=>LoginController());
    Get.lazyPut<AuthProvider>(()=>AuthProvider());
  }
}