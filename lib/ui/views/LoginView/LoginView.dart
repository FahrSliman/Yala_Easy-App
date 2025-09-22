import 'package:YalaEasy/core/enum/request_status.dart';
import 'package:YalaEasy/ui/shared/custom_widget/custom_text_field.dart';
import 'package:YalaEasy/ui/views/LoginView/LoginController.dart';
import 'package:YalaEasy/ui/views/SetNewPass/SetNewPassView.dart';
import 'package:YalaEasy/ui/views/signupView/signupView.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';
import '../../shared/colors.dart';
import '../../shared/utils.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  static bool obscure = false;
  static String? preImage = "visibleEyeField";
  LoginController controller = Get.put<LoginController>(LoginController());
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: screenWidth(20), vertical: screenWidth(5)),
          child: Form(
            key: controller.formKey,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "YaLa EaSy",
                        style: TextStyle(
                            color: AppColors.mainGreyColor,
                            fontSize: screenWidth(14),
                            fontWeight: FontWeight.bold),
                      ),
                      SizedBox(
                        width: screenWidth(28),
                      ),
                      Image(
                        image: AssetImage("images/finallogo.png"),
                      ),
                    ],
                  ),
                  ListTile(
                    title: Text(
                      "أهلا بك",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.mainGreyColor,
                          fontSize: screenWidth(14)),
                    ),
                    subtitle: Text(
                      "سجل دخولك واستمتع بخدماتنا",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontWeight: FontWeight.w400,
                          color: AppColors.mainGreyColor,
                          fontSize: screenWidth(18)),
                    ),
                  ),
                  SizedBox(
                    height: screenWidth(14),
                  ),
                  Column(
                    children: [
                      SizedBox(height: screenWidth(14)),
                      CustomTextField(
                        hintText: "البريد الإلكتروني",
                        controller: controller.emailController,
                        obscure: false,
                        preImage: "userPic",
                        validator: (p0) {
                          if (p0!.isEmpty || !p0.isEmail) {
                            return "تحقق من بريدك الإلكتروني";
                          } else {
                            return null;
                          }
                        },
                      ),
                      SizedBox(height: screenWidth(14)),
                      CustomTextField(
                        obscure: obscure,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "تحقق من كلمة السر";
                          } else {
                            return null;
                          }
                        },

                        hintText: "كلمة السر",
                        controller: controller.passwordController,
                        //  preicon: preicon ,
                        preImage: preImage,
                        onTap: () {
                          setState(() {
                            obscure == false
                                ? preImage = "hiddenEyeField"
                                : preImage = "visibleEyeField";
                            obscure = !obscure;
                          });
                        },
                      ),
                      SizedBox(
                        height: screenWidth(14),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "هل نسيت كلمة السر؟  ",
                            style: TextStyle(
                                fontWeight: FontWeight.w400,
                                color: AppColors.mainGreyColor,
                                fontSize: screenWidth(24)),
                          ),
                          InkWell(
                            onTap: () => Get.to(SetNewPassView()),
                            child: Text(
                              "اعادة تعيين",
                              style: TextStyle(
                                  color: AppColors.mainGreyColor,
                                  fontSize: screenWidth(24),
                                  fontWeight: FontWeight.w700),
                            ),
                          )
                        ],
                      ),
                      SizedBox(
                        height: screenWidth(14),
                      ),
                      Obx(
                        () => controller.requestStatus == RequestStatus.LOADING
                            ? SpinKitCircle(
                                color: AppColors.mainPurpleColor,
                              )
                            : Container(
                                width: screenWidth(1.2),
                                height: screenWidth(8),
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                      backgroundColor:
                                          AppColors.mainPurpleColor,
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(10))),
                                  onPressed: () {
                                    // Get.off(MainView());

                                    controller.runLoadingFutureFunction(
                                        function: controller.loginUser());
                                  },
                                  child: Text(
                                    "تسجيل الدخول",
                                    style: TextStyle(
                                        fontSize: screenWidth(20),
                                        color: Colors.white),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ),
                      ),
                      SizedBox(
                        height: screenWidth(26),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "ليس لديك حساب ؟  ",
                            style: TextStyle(
                                fontWeight: FontWeight.w400,
                                color: AppColors.mainGreyColor,
                                fontSize: screenWidth(24)),
                          ),
                          InkWell(
                            onTap: () => Get.to(()=>SignUpView()),
                            child: Text(
                              "إنشاء حساب",
                              style: TextStyle(
                                  color: AppColors.mainGreyColor,
                                  fontSize: screenWidth(24),
                                  fontWeight: FontWeight.w700),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
