import 'package:fabioo/middlewares/auth_guard.dart';
import 'package:fabioo/pages/home/home_view.dart';
import 'package:fabioo/pages/inspectorPage/inspector_page.dart';
import 'package:fabioo/pages/login/login_page.dart';
import 'package:fabioo/pages/notification/notifications.dart';
import 'package:fabioo/pages/premium_area/premium_area_view.dart';
import 'package:fabioo/pages/support/contacts.dart';
import 'package:get/get.dart';
import 'pages/forget/forgot_page.dart';
import 'pages/otppage/otp_page.dart';
import 'pages/resetpage/reset_page.dart';
import 'pages/support/support.dart';

class RoutesClass {
  static String home = "/";
  static String otpPage = "/otp";
  static String forgetPage = "/forget";
  static String resetPage = "/resetPage";
  static String inspectorpage = "/inspectorpage";
  static String editscreen = "/edit";
  static String notification = "/notifications";
  static String support = "/support";
  static String contact = "/contact";
  static String generalinformation = "/generalinformation";
  static String fascade = "/fascade";
  static String keys = "/keys";
  static String dependency = "/dependency";
  //static String createnew = "/createnew";
  static const home2 = '/home';
  static const premiumArea = '/premium-area';

  static String getHomeRoute() => inspectorpage;

  static List<GetPage> routes = [
    GetPage(name: home, page: () => LoginPage()),
    GetPage(name: otpPage, page: () => OtpPagState()),
    GetPage(name: forgetPage, page: () => ForgetPage()),
    GetPage(name: resetPage, page: () => ResetPage()),
    GetPage(
      name: inspectorpage,
      page: () => const Inspector(),
      middlewares: [
        AuthGuard(), // Add the middleware here
      ],
    ),
    //GetPage(name: editscreen, page: () => const EditScreen()),
    GetPage(name: notification, page: () => const Notifications()),
    GetPage(name: support, page: () => const Support()),
    GetPage(name: contact, page: () => const Contact()),
    GetPage(name: home2, page: () => HomeView()),
    GetPage(
      name: premiumArea,
      page: () => const PremiumAreaView(),
      middlewares: [
        AuthGuard(), // Add the middleware here
      ],
    ),
    // GetPage(name: generalinformation, page: () => GeneralInformation()),
    //  GetPage(name: fascade, page: () => const Fascade()),
    //GetPage(name: keys, page: () => const Keys()),
    // GetPage(name: dependency, page: () => const Dependencies()),
    //GetPage(name: createnew, page: () => const CreateNew()),
  ];
}
