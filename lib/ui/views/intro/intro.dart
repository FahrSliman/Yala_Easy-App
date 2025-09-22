import 'package:YalaEasy/ui/shared/colors.dart';
import 'package:YalaEasy/ui/shared/utils.dart';
import 'package:YalaEasy/ui/views/LoginView/LoginView.dart';
import 'package:YalaEasy/ui/views/mapView/map_view.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:location/location.dart';

class IntroViewr extends StatefulWidget {
  const IntroViewr({super.key});

  @override
  State<IntroViewr> createState() => _IntroViewrState();
}

class _IntroViewrState extends State<IntroViewr> {
  int currentIndex = 0;
  // PageController _controller ;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            children: [
              Align(
                alignment: Alignment.topRight,
                child: Image.asset("images/finallogo.png"),
              ),
              SizedBox(height: 10,),
              Expanded(
                child: PageView.builder(
                  onPageChanged: (int index) {
                    setState(() {
                      currentIndex=index ;
                    });
                  },
                    itemCount: contents.length,
                    itemBuilder: (_, i) {
                      return Column(
                        children: [
                          Padding(
                           padding:  EdgeInsets.symmetric(horizontal: screenWidth(1000)),
                            child: Image.asset(contents[i].image),
                          ),
                          SizedBox(
                            height: screenWidth(16),
                          ),
                          Text(contents[i].title, textAlign: TextAlign.center,
                                style: GoogleFonts.montserrat(
                                      fontSize: screenWidth(16),
                                      color: AppColors.mainGreyColor,
                                     fontWeight: FontWeight.w700
                                    ),),
                          SizedBox(
                            height: screenWidth(18),
                          ),
                          Padding(
                           padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Container(
                              width: screenWidth(1.3),
                              child: Text(contents[i].subTitle,textAlign: TextAlign.center,
                                    style: GoogleFonts.montserrat(
                                      fontSize: screenWidth(16),
                                      color: AppColors.mainGreyColor,
                                     fontWeight: FontWeight.w300
                                    ),
                                   
                                    ),
                            ),
                          ),
        
                      
                          Spacer(),
                           Row(  
                             children: [
                              
                              SizedBox(width: screenWidth(3),),
                               DotsIndicator(
                                 dotsCount: contents.length,
                                 position: currentIndex,
                                 decorator: DotsDecorator(
                                   color: Colors.grey,
                                   activeColor: AppColors.mainPurpleColor,
                                   spacing: EdgeInsets.all(4),
                                   size: const Size.square(8),
                                   
                                  //  activeSize: const Size(20, 8),
                                   shape: RoundedRectangleBorder(
                                     borderRadius: BorderRadius.circular(5),
                                   ),
                                 ),
                               ),
                               SizedBox(width: screenWidth(8),),
                             currentIndex==2 ?  InkWell(
                              onTap: () async {Get.to(LoginView());
                        //         LocationData? currentLocation =
                        //     await locationService.getCurrentLocation();
                        // if (currentLocation != null)
                        //   Get.to(MapView(
                        //     currentLocation: currentLocation,
                        //   ));
                              },
                              child: SvgPicture.asset("images/backIcon.svg")): SizedBox()
                             ],
                           ),
              SizedBox(height: screenWidth(20),)
                        ],
                      );
                    }),
              ),
             
            ],
          ),
        ),
      ),
    );
  }

  Container buildDots(int index, BuildContext context) {
    return Container(
      height: 10,
      width: currentIndex == index ? 25 : 10,
      margin: EdgeInsets.only(right: 5),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20), color: Colors.amber),
    );
  }
}

class IntroContents {
  String image;
  String title;
  String subTitle;
  IntroContents(
      {required this.image, required this.subTitle, required this.title});
}

List<IntroContents> contents = [
  IntroContents(
    image: 'images/intro0.png',
    title: "صيانة شاملة",
    subTitle:
        "صيانة شاملة تحت إشراف مهندسين وخبراء فنيين، يتمتعون بالمهارات والمعدات اللازمة للقيام بعملهم بكفاءة وسهولة.",
  ),
  IntroContents(
    image: 'images/intro1.png',
    title: "تركيب مع ضمان",
    subTitle: "نقوم بتركيب جميع الأجهزة الكهربائية مع ضمان حقيقي.",
  ),
  IntroContents(
    image: 'images/intro2.png',
    title: "24/7",
    subTitle:
       " خدماتنا على مدار 24 ساعة طوال أيام الأسبوع, نسعى دائمًا لتوفير الراحة للعميل."
  )
];
