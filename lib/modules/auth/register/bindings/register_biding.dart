
import 'package:civic_voice/data/providers/auth_provider.dart';
import 'package:get/get.dart';

import '../controller/register_controller.dart';

class RegisterBiding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<RegisterController>(()=>RegisterController());
    Get.lazyPut<AuthProvider>(()=>AuthProvider());  }
}