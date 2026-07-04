
import 'package:civic_voice/data/providers/BaseProvider.dart';
import 'package:get/get_connect/http/src/response/response.dart';

class EngagementProviders extends BaseProvider{
  
  Future<Response> GetAllEngagement(){
    return get("/eng/getAll");
  }
}