import 'package:YalaEasy/ui/shared/colors.dart';
import 'package:YalaEasy/ui/shared/utils.dart';
import 'package:YalaEasy/ui/views/verifyPass/verifyPassController.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class VerifyPassView extends StatefulWidget {
  const VerifyPassView({super.key});

  @override
  State<VerifyPassView> createState() => _VerifyPassViewState();
}

class _VerifyPassViewState extends State<VerifyPassView> {
  VerifyPassController controller = Get.put(VerifyPassController());

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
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
              SizedBox(
                height: screenWidth(6),
              ),
              Text(
                "أدخل الكود الذي تم إرساله",
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: AppColors.mainGreyColor,
                    fontSize: screenWidth(18),
                    fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: screenWidth(10),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: screenWidth(12)),
                child: PinCodeTextField(
                  appContext: context,
                  length: 4,
                  keyboardType: TextInputType.number,
                  pinTheme: PinTheme(
                    shape: PinCodeFieldShape.box,
                    borderRadius: BorderRadius.circular(8),
                    fieldHeight: screenWidth(6),
                    fieldWidth: screenWidth(8),
                    activeFillColor: Colors.white,
                    activeColor: Colors.grey,
                    inactiveColor: Colors.grey,
                    selectedColor: Colors.grey,
                    selectedFillColor: Colors.white,
                    borderWidth: 1,
                  ),
                  onChanged: (value) {},
                  onCompleted: (value) {},
                ),
              ),
              SizedBox(
                height: screenWidth(20),
              ),
              Text(
                "إعادة إرساله",
                textAlign: TextAlign.center,
                style: TextStyle(
                    color: AppColors.mainGreyColor,
                    fontSize: screenWidth(20),
                    fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}