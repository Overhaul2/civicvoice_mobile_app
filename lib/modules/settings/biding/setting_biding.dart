
import 'package:civic_voice/modules/settings/controller/setting_controller.dart';
import 'package:get/get.dart';

class SettingBiding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut<SettingController>(() => SettingController());
  }
}