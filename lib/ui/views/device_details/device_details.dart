import 'package:YalaEasy/ui/shared/colors.dart';
import 'package:YalaEasy/ui/shared/utils.dart';
import 'package:YalaEasy/ui/views/make_request/make_request_view.dart';
import 'package:YalaEasy/ui/views/set_up/setup_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class DeviceDetails extends StatefulWidget {
  final int index;
  final String categoryName;
  const DeviceDetails(
      {super.key, required this.index, required this.categoryName});

  @override
  State<DeviceDetails> createState() => _DeviceDetailsState();
}

class _DeviceDetailsState extends State<DeviceDetails> {
  SetUpController controller = Get.put(SetUpController());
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
                SingleChildScrollView(
                  child: Container(
                    width: screenWidth(1.2),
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
                    child: Padding(
                      padding:  EdgeInsets.symmetric(horizontal: screenWidth(40)),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                "السعر :   ",
                              
                                style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: screenWidth(18)),
                              ),
                              Text(
                                controller.priceList[widget.index],
                              
                                style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: screenWidth(18)),
                              ),

                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                "التفاصيل :   ",
                              
                                style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: screenWidth(18)),
                              ),
                              Text(
                                controller.detailsList[widget.index],
                              
                                style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: screenWidth(18)),
                              ),

                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                "المواصفات :   ",
                              
                                style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: screenWidth(18)),
                              ),
                              Text(
                                controller.descriptionList[widget.index],
                              
                                style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: screenWidth(18)),
                              ),

                            ],
                          ),
                          
                        ],
                      ),
                    ),
                  ),
                ),
               
               SizedBox(height: screenWidth(20),),
                  Container(
                    width: screenWidth(1.2),
                    height: screenWidth(8),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.mainPurpleColor,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10))),
                      onPressed: () {
                        Get.to(MakeRequestView());
                      },
                      child: Text(
                        "اطلب الخدمة",
                        style: TextStyle(
                            fontSize: screenWidth(20), color: Colors.white),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
