import 'package:YalaEasy/ui/shared/colors.dart';
import 'package:YalaEasy/ui/shared/utils.dart';
import 'package:YalaEasy/ui/views/main_view/home_view/home_controller.dart';
import 'package:YalaEasy/ui/views/repairing_view/repairing_view.dart';
import 'package:YalaEasy/ui/views/set_up/setup_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

class ChooseService extends StatefulWidget {
  final int id;
  final String name ;
  ChooseService({super.key, required this.id, required this.name});

  @override
  State<ChooseService> createState() => _ChooseServiceState();
}

class _ChooseServiceState extends State<ChooseService> {
  List options = ["تنصيب", "صيانة"];
  HomePageController controller = HomePageController();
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
                  child:InkWell(
                    onTap: ()=> Get.back(),
                    child: SvgPicture.asset("images/backIcon.svg"))),
                  SizedBox(height: screenWidth(12),),
              Container(
                  width: screenWidth(1.2),
                  height: screenWidth(8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.white,
                    border: Border.all(
                        width: 0.5, color: AppColors.mainPurpleColor),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.3),
                        spreadRadius: 2,
                        blurRadius: 5,
                      ),
                    ],
                  ),
                  child: Center(
                      child: Text( 
                    widget.name ,
                    style: TextStyle(
                        fontWeight: FontWeight.w700, fontSize: screenWidth(18)),
                  ))),
                  SizedBox(height: screenWidth(14),),
                  Align(
                    alignment: Alignment.topRight,
                    child: Padding(
                      padding:  EdgeInsets.only(right: screenWidth(22)),
                      child: Text("اختر نوع الخدمة :",style:  TextStyle(
                          fontWeight: FontWeight.w400, fontSize: screenWidth(17)),),
                    )),
                    SizedBox(height: screenWidth(14),),

                    
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  InkWell(
                    onTap: () {
                      storage.setType(0);
                      Get.to(SetUpView(categoryName: widget.name,typeOfService:options[0],));
                      print(storage.getType());
                  //  seccontroller.fetchDevicesByCategory();
                    },
                    child: Container(
                      width: screenWidth(2.5),
                      height: screenWidth(9),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: AppColors.bcktextcolor
                      ),
                      child: Center(child: Text( options[0],
                      style:  TextStyle(
                          fontWeight: FontWeight.w400, fontSize: screenWidth(18)),),),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      storage.setType(1);
                      Get.to(RepairingView(categoryName: widget.name,typeOfService:options[1],));
                      print(storage.getType());
                    },
                    child: Container(
                      width: screenWidth(2.5),
                      height: screenWidth(9),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: AppColors.bcktextcolor
                      ),
                      child: Center(child: Text(options[1],style:  TextStyle(
                          fontWeight: FontWeight.w400, fontSize: screenWidth(18)))),
                    ),
                  ),
                ],
              ),
              SizedBox(height: screenWidth(12),),
              Image(image: AssetImage("images/chooseServicePic.png",),width:screenWidth(1.1) ,height: screenWidth(1),)
            ],
          ),
        ),
      ),
    );
  }
}
