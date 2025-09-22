import 'package:YalaEasy/ui/shared/colors.dart';
import 'package:YalaEasy/ui/shared/utils.dart';
import 'package:YalaEasy/ui/views/make_request/make_request_view.dart';
import 'package:YalaEasy/ui/views/repairing_view/repairingController.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class RepairingView extends StatefulWidget {
  final String categoryName;
  final String typeOfService;
   RepairingView({super.key, required this.categoryName, required this.typeOfService});

  @override
  State<RepairingView> createState() => _RepairingViewState();
}

class _RepairingViewState extends State<RepairingView> {
   RepairingController controller = Get.put(RepairingController());
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
         body: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: screenWidth(20), vertical: screenWidth(20)),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Align(
                    alignment: Alignment.topLeft,
                    child: InkWell(
                        onTap: () => Get.back(),
                        child: SvgPicture.asset("images/backIcon.svg"))),
                SizedBox(
                  height: screenWidth(12),
                ),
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
                      widget.categoryName,
                      style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: screenWidth(18)),
                    ))),
                SizedBox(
                  height: screenWidth(14),
                ),
                Padding(
                  padding: EdgeInsets.only(right: screenWidth(22)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "اختر نوع الجهاز :",
                        style: TextStyle(
                          fontWeight: FontWeight.w400,
                          fontSize: screenWidth(17),
                        ),
                      ),
                      Container(
                        width: screenWidth(2.5),
                        height: screenWidth(9),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: Colors.grey[200]),
                        child: Center(
                          child: Text(
                            widget.typeOfService,
                            style: TextStyle(
                                fontWeight: FontWeight.w400,
                                fontSize: screenWidth(18)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: screenWidth(14),
                ),
                Obx(() {
                  if (controller.nameList.isEmpty) {
                    return Center(
                        child: CircularProgressIndicator(
                      color: AppColors.mainPurpleColor,
                    ));
                  } else {
                    return ListView.builder(
                      shrinkWrap: true,
                      scrollDirection: Axis.vertical,
                      itemCount: controller.nameList.length != 1
                          ? controller.nameList.length ~/ 2
                          : controller.nameList.length,
                      itemBuilder: (context, index) {
                        return Row(
                          children: [
                            Expanded(
                              child: InkWell(
                                onTap: () {
                                  Get.to(MakeRequestView());
                                },
                                child: Container(
                                  width: screenWidth(5),
                                  height: screenWidth(2.5),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    color: Colors.white,
                                    border: Border.all(
                                      width: 0.5,
                                      color: AppColors.mainPurpleColor,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.withOpacity(0.3),
                                        spreadRadius: 2,
                                        blurRadius: 5,
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    children: [
                                      SizedBox(height: screenWidth(24)),
                                      Text(
                                        controller.nameList[index * 2],
                                        style: TextStyle(
                                          fontWeight: FontWeight.w500,
                                        
                                          fontSize: screenWidth(18),
                                        ),
                                      ),
                                      
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: screenWidth(20)),
                            controller.nameList.length > 1
                                ? Expanded(
                                    child: InkWell(
                                      onTap: () {
                                  Get.to(MakeRequestView());
                                },
                                      child: Container(
                                        width: screenWidth(5),
                                        height: screenWidth(2.5),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(8),
                                          color: Colors.white,
                                          border: Border.all(
                                            width: 0.5,
                                            color: AppColors.mainPurpleColor,
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.grey.withOpacity(0.3),
                                              spreadRadius: 2,
                                              blurRadius: 5,
                                            ),
                                          ],
                                        ),
                                        child: Column(
                                          children: [
                                            SizedBox(height: screenWidth(24)),
                                            Text(
                                              controller
                                                  .nameList[index * 2 + 1],
                                              style: TextStyle(
                                                fontWeight: FontWeight.w500,
                                                
                                                fontSize: screenWidth(18),
                                              ),
                                            ),
                                            
                                          ],
                                        ),
                                      ),
                                    ),
                                  )
                                : SizedBox(
                                    height: 1,
                                  )
                          ],
                        );
                      },
                    );
                  }
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}