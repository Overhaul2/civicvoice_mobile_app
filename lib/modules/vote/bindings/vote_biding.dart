
import 'package:civic_voice/modules/vote/controller/vote_controller.dart';
import 'package:get/get.dart';

class VoteBiding extends Bindings{

  @override
  void dependencies() {
    Get.lazyPut<VoteController>(() => VoteController());
  }
}