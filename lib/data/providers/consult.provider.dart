
import 'package:civic_voice/data/providers/BaseProvider.dart';
import 'package:get/get.dart';

class ConsultProvider extends BaseProvider{

  Future<Response> getAllConsults() {
    return get("/consult/allConsult");
  }
}