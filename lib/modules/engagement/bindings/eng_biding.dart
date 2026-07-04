
import 'package:civic_voice/data/providers/eng.provider.dart';
import 'package:civic_voice/modules/engagement/controller/Eng_controller.dart';
import 'package:get/get.dart';

class EngBiding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<EngController>(
      () => EngController(),
    );
    Get.lazyPut<EngagementProviders>(()=>EngagementProviders());
  }
}