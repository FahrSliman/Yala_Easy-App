import 'package:YalaEasy/ui/shared/colors.dart';
import 'package:YalaEasy/ui/shared/custom_widget/custom_text_field.dart';
import 'package:YalaEasy/ui/views/LoginView/LoginView.dart';
import 'package:YalaEasy/ui/views/signupView/signupController.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../shared/utils.dart';

class SignUpView extends StatefulWidget {
  const SignUpView({Key? key}) : super(key: key);

  @override
  State<SignUpView> createState() => _SignUpViewState();
}

class _SignUpViewState extends State<SignUpView> {
  SignupController sController = Get.put<SignupController>(SignupController());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: screenWidth(20), vertical: screenWidth(20)),
          child: Form(
            key: sController.sKey,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.topLeft,
                    child: InkWell(
                        onTap: () => Get.back(),
                        child: SvgPicture.asset("images/backIcon.svg")),
                  ),
                  SizedBox(
                    height: screenWidth(14),
                  ),
                  Text(
                    "إنشاء حساب",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: screenWidth(14), fontWeight: FontWeight.bold),
                  ),
                  SizedBox(
                    height: screenWidth(14),
                  ),
                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: CustomTextField(
                              controller: sController.fname,
                              hintText: 'الاسم الأول',
                              obscure: false,
                              validator: (p0) {
                          if (p0!.isEmpty ||p0==null ) {
                            return "الرجاء إدخال لاسم الأول" ;
                          } return null ;
                        },
                            ),
                          ),
                          SizedBox(width: screenWidth(10)),
                          Expanded(
                            child: CustomTextField(
                                obscure: false,
                                controller: sController.lname,
                                hintText: 'الاسم الأخير',
                                validator: (p0) {
                          if (p0!.isEmpty|| p0==null ) {
                            return "الرجاء إدحال الاسم الأخير" ;
                          } return null ;
                        },
                                ),
                          ),
                        ],
                      ),
                      SizedBox(height: screenWidth(16)),
                      CustomTextField(
                        hintText: 'رقم الهاتف',
                        obscure: false,
                        controller: sController.email,
                        validator: (p0) {
                          if (p0!.isEmpty || p0 ==null ) {
                            return "الرجاء إدخال البريد الخاص بك" ;
                          }
                          return null ;
                        },
                      ),
                      SizedBox(height: screenWidth(16)),
                      CustomTextField(
                        obscure: false,
                        controller: sController.password, hintText: 'كلمة السر',
                        validator: sController.validatePassword ,
                        
                      ),
                      SizedBox(height: screenWidth(16)),
                      CustomTextField(
                        controller: sController.password_confirmation,
                        hintText: 'تأكيد كلمة السر', obscure: false,
                         validator: sController.validateVerifyPassword ,
                      ),
                      SizedBox(
                        height: screenWidth(16),
                      ),
                      Text("يجب أن تكون كلمة السر أكثر من خمسة أحرف *"),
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
                          onPressed: () {
                            
                            sController.registerAccount();
                          },
                          child: Text(
                            "إنشاء حساب",
                            style: TextStyle(
                                fontSize: screenWidth(20), color: Colors.white),
                            textAlign: TextAlign.center,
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
                            " لديك حساب ؟  ",
                            style: TextStyle(
                                color: AppColors.mainGreyColor,
                                fontSize: screenWidth(24)),
                          ),
                          InkWell(
                            onTap: () => Get.to(()=>LoginView()),
                            child: Text(
                              "تسجيل الدخول",
                              style: TextStyle(
                                  color: AppColors.mainGreyColor,
                                  fontSize: screenWidth(24)),
                            ),
                          )
                        ],
                      ),
                      SizedBox(
                        height: screenWidth(20),
                      ),
                      Text(
                        "أو عن طريق",
                        style: TextStyle(
                            color: AppColors.mainGreyColor,
                            fontSize: screenWidth(20),
                            fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(
                        height: screenWidth(14),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          SvgPicture.asset("images/googlePic.svg"),
                          SvgPicture.asset("images/facebookPic.svg"),
                        ],
                      )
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
