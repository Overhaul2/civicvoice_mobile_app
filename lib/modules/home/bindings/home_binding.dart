
import 'package:civic_voice/data/providers/consult.provider.dart';
import 'package:get/get.dart';
import '../controller/homme_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<Homecontroller>(() => Homecontroller());
    Get.lazyPut<ConsultProvider>(() => ConsultProvider());
  }
}