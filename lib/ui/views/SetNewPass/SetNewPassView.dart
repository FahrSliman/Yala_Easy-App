import 'package:YalaEasy/ui/shared/colors.dart';
import 'package:YalaEasy/ui/shared/custom_widget/custom_text_field.dart';
import 'package:YalaEasy/ui/shared/utils.dart';
import 'package:YalaEasy/ui/views/SetNewPass/SetNewPassController.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:flutter/cupertino.dart';
class SetNewPassView extends StatefulWidget {
   SetNewPassView({super.key});

  @override
  State<SetNewPassView> createState() => _SetNewPassViewState();
}

class _SetNewPassViewState extends State<SetNewPassView> {
   SetNewPassController controller = Get.put(SetNewPassController());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: screenWidth(20), vertical: screenWidth(20)),
          child: Column(
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: InkWell(
                    onTap: () => controller.backFunk(),
                    child: SvgPicture.asset("images/backIcon.svg")),
              ),
              SizedBox(
                height: screenWidth(12),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "YaLa EaSy",
                    style: TextStyle(
                        color:  AppColors.mainGreyColor,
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
              SizedBox(
                height: screenWidth(10),
              ),
              Text(
                "  إنشاء كلمة سر جديدة",
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: AppColors.mainGreyColor,
                    fontSize: screenWidth(16),
                    fontWeight: FontWeight.w700),
              ),
              SizedBox(
                height: screenWidth(12),
              ),
              Obx(
                () => Column(
                  children: [
                    SizedBox(height: screenWidth(14)),
                    CustomTextField(
                      hintText: "كلمة السر الجديدة",
                      controller: controller.passwordController,
                      obscure: controller.obscure.value,
                      preImage: controller.preImage.value,
                      validator: controller.validatePassword,
                      onTap: () {
                      controller.toggleObscure();
                      },
                    ),
                    SizedBox(height: screenWidth(16)),
                    CustomTextField(
                      obscure: controller.obscure.value,
                      validator: controller.validateVerifyPassword,
                                
                      hintText: "تأكيد كلمة السر ",
                      controller: controller.verifyPassController,
                      
                      preImage: controller.preImage.value,
                      onTap: () {
                        controller.toggleObscure();
                      },
                    ),
                    SizedBox(
                      height: screenWidth(14),
                    ),
                    Container(
                      width: screenWidth(1.2),
                      height: screenWidth(8),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.mainPurpleColor,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10))),
                        onPressed: () {controller.navigateFunc();},
                        child: Text(
                          "تغيير كلمة السر",
                          style: TextStyle(
                              fontSize: screenWidth(20), color: Colors.white),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: screenWidth(26),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
