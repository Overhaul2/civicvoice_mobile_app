import 'package:civic_voice/data/providers/BaseProvider.dart';
import 'package:get/get_connect/http/src/response/response.dart';

class VoteProvider extends BaseProvider {
  Future<Response> vote(Map<String, dynamic> body) {
    return post("/vote/submit", body);
  }

  Future<Response> hasVoted(String consultationId) {
    return get("/vote/check/?consultationId=$consultationId");
  }
}
