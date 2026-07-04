import 'package:civic_voice/modules/appropos/bindings/about_biding.dart';
import 'package:civic_voice/modules/appropos/view/about_view.dart';
import 'package:civic_voice/modules/auth/login/bindings/login_biding.dart';
import 'package:civic_voice/modules/auth/login/view/login.dart';
import 'package:civic_voice/modules/auth/otp/bindings/otp_biding.dart';
import 'package:civic_voice/modules/auth/otp/view/otp_view.dart';
import 'package:civic_voice/modules/auth/register/bindings/register_biding.dart';
import 'package:civic_voice/modules/auth/register/view/register_view.dart';
import 'package:civic_voice/modules/engagement/bindings/eng_biding.dart';
import 'package:civic_voice/modules/engagement/details/view/detail.view.dart';
import 'package:civic_voice/modules/engagement/view/eng_view.dart';
import 'package:civic_voice/modules/home/bindings/home_binding.dart';
import 'package:civic_voice/modules/home/view/home_view.dart';
import 'package:civic_voice/modules/profile/bindings/profile_biding.dart';
import 'package:civic_voice/modules/profile/view/profile_Vie.dart';
import 'package:civic_voice/modules/settings/biding/setting_biding.dart';
import 'package:civic_voice/modules/settings/view/setting_view.dart';
import 'package:civic_voice/modules/support/bindings/support_biding.dart';
import 'package:civic_voice/modules/support/view/support_view.dart';
import 'package:civic_voice/modules/vote/bindings/vote_biding.dart';
import 'package:civic_voice/modules/vote/view/vote_view.dart';
import 'package:civic_voice/routes/app_routes.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class MyAppPages {
  static final initialRoute = Routes.login;

  static final storage = GetStorage();

  static String get getInitialRoute {
    bool isLoggedIn = storage.read('isLoggedIn') ?? false;
    String? token = storage.read('token');

    if (isLoggedIn && token != null) {
      return "/homme"; 
    } else {
      return "/login";
    }
  }

  static final routes = [
    // GetPage(name: Routes.splash, page: () => SplashScreen()),
    GetPage(name: Routes.home, page: () => HomeView(), binding: HomeBinding()),
    GetPage(
      name: Routes.login,
      page: () => LoginView(),
      binding: LoginBiding(),
    ),
    GetPage(
      name: Routes.register,
      page: () => RegisterView(),
      binding: RegisterBiding(),
    ),
    // GetPage(name: Routes.forgotPassword, page: () => ForgotPasswordScreen()),
    GetPage(name: Routes.otp, page: () => OtpView(), binding: OtpBiding()),
    GetPage(
      name: Routes.profile,
      page: () => ProfileVie(),
      binding: ProfileBiding(),
    ),
    GetPage(
      name: Routes.settings,
      page: () => SettingView(),
      binding: SettingBiding(),
    ),
    GetPage(
      name: Routes.about,
      page: () => AboutView(),
      binding: AboutBiding(),
    ),
    GetPage(
      name: Routes.support,
      page: () => SupportView(),
      binding: SupportBiding(),
    ),
    GetPage(name: Routes.vote, page: () => VoteView(), binding: VoteBiding()),
    GetPage(
      name: Routes.engagement,
      page: () => EngView(),
      binding: EngBiding(),
    ),
     GetPage(
      name: Routes.engagementDetail,
      page: () => EngagementDetailView(),
    ),
  ];
}
