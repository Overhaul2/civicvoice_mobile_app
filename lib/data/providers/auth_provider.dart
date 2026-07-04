import 'package:civic_voice/data/models/user.login.model.dart';
import 'package:civic_voice/data/models/user.register.model.dart';
import 'package:civic_voice/data/providers/BaseProvider.dart';
import 'package:get/get.dart';

class AuthProvider extends BaseProvider {
  // final String baseUrl = "http://10.0.2.2:5000/api/auth";
  // final String baseUrl2 = "http://10.10.9.210:5000/api/auth";
  // @override
  // void onInit() {
  //   httpClient.baseUrl = "http://10.10.9.210:5000/api/auth";
  //   httpClient.timeout = const Duration(seconds: 10);

  //   super.onInit();
  // }

  Future<Response> login(LoginModel data) {
    return post("/auth/login", data.toJson());
  }

  Future<Response> register(UserRegisterModel data) {
    return post("/auth/register", data.toJson());
  }

  Future<Response> refreshToken() {
    return post("/auth/refreshtoken", {});
  }

  Future<Response> ressetPassword() {
    return post("/auth/ressetpassword", {});
  }

  Future<Response> getOtp() {
    return post("/auth/getotp", {});
  }

  Future<Response> validateOTP() {
    return post("/auth/validateotp", {});
  }
}
