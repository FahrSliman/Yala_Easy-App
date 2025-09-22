import 'package:YalaEasy/core/services/base_controller.dart';
import 'package:YalaEasy/ui/views/intro/intro.dart';
import 'package:get/get.dart';
import '../../shared/utils.dart';

class SplashScreenController extends BaseController {
     void onInit() {
    
    Future.delayed(Duration(seconds: 3)).then((value) {
      // if (storage.getFirstLunch()) {
      //   Get.off(IntroView());
      // } else {
      //   // Get.off(storage.getIsLoggedIn() ? HomeView() : LoginView());
      // }
      Get.off(IntroViewr());
      //Get.back();
      storage.setFirstLunch(false);
    });
    super.onInit();
  }
}
