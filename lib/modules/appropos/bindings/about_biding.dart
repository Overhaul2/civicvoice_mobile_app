
import 'package:civic_voice/modules/appropos/controller/about_controller.dart';
import 'package:get/get.dart';

class AboutBiding extends Bindings{

  @override
  void dependencies() {
    Get.lazyPut<AboutController>(
      () => AboutController(),
    );
  }
}