
import 'package:civic_voice/modules/support/controller/support_controller.dart';
import 'package:get/get.dart';

class SupportBiding extends Bindings{

  @override
  void dependencies() {
    Get.lazyPut<SupportController>(
      () => SupportController(),
    );
  }
}