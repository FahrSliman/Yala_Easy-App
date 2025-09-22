import 'package:YalaEasy/ui/shared/colors.dart';
import 'package:YalaEasy/ui/shared/utils.dart';
import 'package:YalaEasy/ui/views/chooseService/chooseService.dart';
import 'package:YalaEasy/ui/views/main_view/home_view/home_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:marquee/marquee.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  HomePageController controller = Get.put(HomePageController());
  List<String> notifications = [
    "شريط إعلانات متحرك 1.",
    "شريط إعلانات متحرك 2.",
    "شريط إعلانات متحرك 3..",
  ];
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
                horizontal: screenWidth(20), vertical: screenWidth(20)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SvgPicture.asset(
                      "images/user.svg",
                      width: screenWidth(12),
                    ),
                    Container(
                        width: screenWidth(3),
                        height: screenWidth(11),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: AppColors.mainPurpleColor),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            SvgPicture.asset("images/coins.svg"),
                            Text(
                              controller.points.value.toString(),
                              style: GoogleFonts.montserrat(
                                  fontSize: screenWidth(22)),
                            ),
                          ],
                        )),
                  ],
                ),
                SizedBox(
                  height: screenWidth(30),
                ),
                Center(
                  child: Container(
                    width: screenWidth(1.4),
                    height: screenWidth(15),
                    color: Color.fromRGBO(195, 174, 253, 1),
                    child: Marquee(
                      showFadingOnlyWhenScrolling: true,
                      text: notifications.join("   "),
                      style: TextStyle(color: Colors.white),
                      scrollAxis: Axis.horizontal,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      blankSpace: 20.0,
                      velocity: 100.0,
                      pauseAfterRound: Duration(seconds: 3),
                      startPadding: 0.0,
                      accelerationDuration: Duration(milliseconds: 500),
                      accelerationCurve: Curves.linear,
                      decelerationDuration: Duration(milliseconds: 500),
                      decelerationCurve: Curves.easeOut,
                    ),
                  ),
                ),
                SizedBox(
                  height: screenWidth(20),
                ),
                ListTile(
                  title: Text(
                    "اختر الخدمة",
                    style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: AppColors.mainGreyColor,
                        fontSize: screenWidth(12)),
                  ),
                  subtitle: Text(
                    "احصل على أفضل الخدمات بأفضل الأسعار .",
                    style: TextStyle(
                        fontWeight: FontWeight.w400,
                        color: AppColors.mainGreyColor,
                        fontSize: screenWidth(22)),
                  ),
                ),
                Obx(() {
                  if (controller.categories.isEmpty) {
                    return Center(
                        child: CircularProgressIndicator(
                      color: AppColors.mainPurpleColor,
                    ));
                  } else {
                    return ListView.builder(
                      shrinkWrap: true,
                      scrollDirection: Axis.vertical,
                      itemCount: controller.categories.length != 1
                          ? controller.categories.length ~/ 2
                          : controller.categories.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding:
                              EdgeInsets.symmetric(vertical: screenWidth(30)),
                          child: Row(
                            children: [
                              Expanded(
                                child: InkWell(
                                  onTap: () {
                                    storage.setCategoryId(
                                        controller.categories[index * 2].id);
                                    Get.to(ChooseService(
                                      id: controller.categories[index * 2].id,
                                      name:
                                          controller.categories[index * 2].name,
                                    ));
                                    print(storage.getCategoryId());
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
                                          controller.categories[index * 2].name,
                                          style: TextStyle(
                                            fontWeight: FontWeight.w500,
                                            fontSize: screenWidth(18),
                                          ),
                                        ),
                                        SizedBox(
                                          height: screenWidth(40),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(width: screenWidth(20)),
                              controller.categories.length > 1
                                  ? Expanded(
                                      child: InkWell(
                                        onTap: () {
                                          storage.setCategoryId(controller
                                              .categories[index * 2 + 1].id);
                                          Get.to(ChooseService(
                                            id: controller
                                                .categories[index * 2 + 1].id,
                                            name: controller
                                                .categories[index * 2 + 1].name,
                                          ));
                                          print(storage.getCategoryId());
                                        },
                                        child: Container(
                                          width: screenWidth(5),
                                          height: screenWidth(2.5),
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            color: Colors.white,
                                            border: Border.all(
                                              width: 0.5,
                                              color: AppColors.mainPurpleColor,
                                            ),
                                            boxShadow: [
                                              BoxShadow(
                                                color: Colors.grey
                                                    .withOpacity(0.3),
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
                                                    .categories[index * 2 + 1]
                                                    .name,
                                                style: TextStyle(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: screenWidth(18),
                                                ),
                                              ),
                                              SizedBox(
                                                height: screenWidth(40),
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    )
                                  : SizedBox(
                                      height: 1,
                                    )
                            ],
                          ),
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
class ScreenOne extends StatefulWidget {
  const ScreenOne({super.key});

  @override
  State<ScreenOne> createState() => _ScreenOneState();
}

class _ScreenOneState extends State<ScreenOne> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [Text("data")],
      ),
    );
  }
}