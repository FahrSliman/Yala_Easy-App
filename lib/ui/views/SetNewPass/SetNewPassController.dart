import 'package:YalaEasy/core/services/base_controller.dart';
import 'package:YalaEasy/ui/views/verifyPass/verifyPassView.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter/cupertino.dart';
class SetNewPassController extends BaseController{
    TextEditingController passwordController = TextEditingController();
  TextEditingController verifyPassController = TextEditingController();
   RxBool obscure = false.obs;
   RxString preImage = "visibleEyeField".obs;
   void toggleObscure() {
   
    preImage.value = obscure.value ? "visibleEyeField" : "hiddenEyeField";
     obscure.value = !obscure.value;
    update();
  }
  void backFunk()
{
  Get.back();
}
String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "تحقق من كلمة السر";
    }
    return null;
  }

  String? validateVerifyPassword(String? value) {
    if (value == null || value.isEmpty) {
      return "تحقق من كلمة السر";
    }
    if (value != passwordController.text) {
      return "كلمة السر غير متطابقة";
    }
    return null;
  }
  void navigateFunc(){
    Get.to(VerifyPassView());
  }
   

}