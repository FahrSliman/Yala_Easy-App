// ignore_for_file: deprecated_member_use

import 'package:YalaEasy/ui/shared/colors.dart';
import 'package:YalaEasy/ui/shared/utils.dart';
import 'package:YalaEasy/ui/views/splashScreenView.dart/Splashscreencontroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
class SplashScreenView extends StatefulWidget {
  const SplashScreenView({super.key});

  @override
  State<SplashScreenView> createState() => _SplashScreenViewState();
}

class _SplashScreenViewState extends State<SplashScreenView> {
  SplashScreenController controller = Get.put(SplashScreenController());
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body : Column(

          children: [
           SizedBox(height:  screenWidth(1.4),),
    Center(child: Image(image: AssetImage("images/splash.png"),width: screenWidth(1.1),height: screenWidth(3),)),
    SizedBox(height: screenWidth(30),),
    Center(child: Text("ELECTRICAL SOULTIONS",style: TextStyle(fontSize: screenWidth(14),color: AppColors.mainGreyColor))),


          ],
        ),
         ));
  }
}


//◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤◢◤
