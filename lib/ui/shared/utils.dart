import 'package:YalaEasy/core/services/location_service.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:YalaEasy/core/data/repositories/shared_preferences_repositories.dart';
import 'package:YalaEasy/ui/shared/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import '../../app/myapp_controller.dart';
import '../../core/enum/connectivity_status.dart';
import '../../core/services/cart_services.dart';
import '../../core/services/connectivity_service.dart';

bool isEmail(String value) {
  String p =
      r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';

  RegExp regExp = RegExp(p);

  return regExp.hasMatch(value);
}

bool isPassword(String value) {
  String p = r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$';

  RegExp regExp = RegExp(p);

  return regExp.hasMatch(value);
}

double screenWidth(double percent) {
  return Get.size.width / percent;
}

double screenHeight(double percent) {
  return Get.size.height / percent;
}
// Get.put(SharedPreferencesRepositoriy())
SharedPreferencesRepositories get storage => Get.find<SharedPreferencesRepositories>();

CartService get cartService => Get.find<CartService>();
// LocationService get locationService => Get.find<LocationService>();
ConnectivityService get connectivityService => Get.find<ConnectivityService>();
// NotificationService get notificationService => Get.find<NotificationService>();

bool get isOnline =>
    Get.find<MyAppController>().connectionStatus == ConnectivityStatus.ONLINE;

void fadeInTransition(Widget view) {
  Get.to(view, transition: Transition.fadeIn);
}
final TextStyle myAppTextStyle = TextStyle(
  fontFamily: 'fontassets/Montserrat-Bold.ttf',
);
void customLoader() => BotToast.showCustomLoading(toastBuilder: (builder) {
      return Container(
        width: screenWidth(5),
        height: screenWidth(5),
        decoration: BoxDecoration(
            color: AppColors.mainBlueColor.withOpacity(0.5),
            borderRadius: BorderRadius.circular(15)),
        child: SpinKitCircle(color: AppColors.mainBlueColor),
      );
    });

double get taxAmount => 0.18;
double get deliveryAmount => 0.1;

void checkConnection(Function function) {
  if (isOnline)
    function() ;
  else
    // CustomToast.showMessage(
    //     meassage: 'Please check internet connection',
    //     messageType: MessageType.WARNING);
    BotToast.showText(text: "Please check internet connection");
}

// // دالة تنفيذ تسجيل الدخول باستخدام Facebook
// Future<void> loginWithFacebook() async {
//   try {
//     final LoginResult result = await FacebookAuth.instance.login();

//     if (result.status == LoginStatus.success) {
//       // نجاح تسجيل الدخول
//       final AccessToken accessToken = result.accessToken!;
//       // استخراج بيانات المستخدم
//       final userData = await FacebookAuth.instance.getUserData();
//       // قم بتنفيذ الإجراءات اللازمة عند تسجيل الدخول بنجاح
//     } else if (result.status == LoginStatus.cancelled) {
//       // تم إلغاء تسجيل الدخول
//     } else {
//       // حدث خطأ أثناء تسجيل الدخول
//     }
//   } catch (e) {
//     // استثناء معالجة الأخطاء
//     print('Error: $e');
//   }
// }

