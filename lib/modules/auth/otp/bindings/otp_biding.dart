
import 'package:civic_voice/modules/auth/otp/controller/otp_controller.dart';
import 'package:get/get.dart';

class OtpBiding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OtpController>(()=> OtpController());
  }
}