import 'package:YalaEasy/ui/shared/colors.dart';
import 'package:YalaEasy/ui/shared/custom_widget/custom_text_field.dart';
import 'package:YalaEasy/ui/shared/utils.dart';
import 'package:YalaEasy/ui/views/make_request/make_request_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class MakeRequestView extends StatefulWidget {
  const MakeRequestView({super.key});

  @override
  State<MakeRequestView> createState() => _MakeRequestViewState();
}

class _MakeRequestViewState extends State<MakeRequestView> {
  MakeRequestController controller = Get.put(MakeRequestController());
  String? selectedMonth ;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Padding(
          padding: EdgeInsets.symmetric(
              horizontal: screenWidth(20), vertical: screenWidth(20)),
          child: Form(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: InkWell(
                      onTap: () => Get.back(),
                      child: SvgPicture.asset("images/backIcon.svg")),
                ),
                SizedBox(
                  height: screenWidth(24),
                ),
                Text(
                  "سعيدون لتعاملك معنا !.",
                  style: TextStyle(
                      fontSize: screenWidth(15), fontWeight: FontWeight.bold),
                ),
                SizedBox(
                  height: screenWidth(24),
                ),
                Text(
                  " يرجى تعبئة البيانات المطلوبة بدقة لنتمكن من تقدمة أفضل الخدمات لك",
                  style: TextStyle(
                      fontSize: screenWidth(18), fontWeight: FontWeight.bold),
                ),
                SizedBox(
                  height: screenWidth(10),
                ),
                Text(
                  "أدخل الاسم ( الأول + الأخير ) لطالب الخدمة",
                  style: TextStyle(
                      fontSize: screenWidth(20), fontWeight: FontWeight.w400),
                ),
                SizedBox(
                  height: screenWidth(100),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: CustomTextField(
                        controller: controller.fname,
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
                          controller: controller.lname,
                          hintText: 'الاسم الأخير',
                           validator: (p0) {
                            if (p0!.isEmpty|| p0==null ) {
                              return "الرجاء إدحال الاسم الأخير" ;
                            } else {return null ;}
                          
                          },
                          ),
                    ),
                  ],
                ),
                SizedBox(
                  height: screenWidth(16),
                ),
                Text(
                  "ادخل رقم للتواصل ( يتواجد عليه الواتساب )",
                  style: TextStyle(
                      fontSize: screenWidth(20), fontWeight: FontWeight.w400),
                ),
                SizedBox(
                  height: screenWidth(100),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Expanded(
                        child: TextFormField(
                      controller: controller.phone,
                      textDirection: TextDirection.ltr,
                      cursorRadius: Radius.circular(10),
                      cursorColor: AppColors.mainGreyColor,
                      keyboardType: TextInputType.number,
                        validator: (p0) {
                            if (p0!.isEmpty || p0 ==null ) {
                              return "الرجاء إدخال الرقم الخاص بك" ;
                            }
                           else {return null ;}
                          },
                      decoration: InputDecoration(
                        hintText: "xxxxx",
                         
                        hintTextDirection: TextDirection.ltr,
                        contentPadding: EdgeInsets.only(top: screenWidth(25)),
                        focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                                color: Color.fromRGBO(168, 168, 168, 1),
                                width: 2)),
                      ),
                    )),
                    SizedBox(width: screenWidth(40)),
                    Padding(
                      padding: EdgeInsets.only(top: screenWidth(13)),
                      child: Column(
                        children: [
                          Text("963+"),
                          Container(
                              color: AppColors.mainBlackColor,
                              width: screenWidth(6),
                              height: 1)
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: screenWidth(16),
                ),
                DropdownButton<String>(
                    value: selectedMonth,
                    hint: Text("الشهر"),
                    onChanged: (newValue) {
            setState(() {
              selectedMonth = newValue;
            });
                    },
                    items: <String>[
            'كانون الثاني (يناير)',
            'شباط (فبراير)',
            'آذار (مارس)',
            'نيسان (أبريل) ',
            'أيّار (مايو)',
            'حزيران (يونيو)',
            'تموز (يوليو)',
            'آب (أغسطس)',
            'أيلول (سبتمبر)',
            'تشرين الأول (أكتوبر)',
            'تشرين الثاني (نوفمبر)',
            'كانون الأول (ديسمبر)',
                    ].map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(
              value: value,
              
              child: Text(value),
            );
                    }).toList(),
                  ),
                  SizedBox(height: screenWidth(15),),
                Text(
                  "ادخل موقعك ( المحافظة , الشارع )",
                  style: TextStyle(
                      fontSize: screenWidth(20), fontWeight: FontWeight.w400),
                ),
                CustomTextField(
                  controller: controller.location,
                  hintText : "المحافظة , الشارع",
                  obscure: false,
                    validator: (p0) {
                            if (p0!.isEmpty || p0 ==null ) {
                              return "الرجاء إدخال الموقع الخاص بك" ;
                            }
                           else {return null ;}
                          },
                ),
                SizedBox(
                  height: screenWidth(12),
                ),
                Center(
                  child: Container(
                    width: screenWidth(1.2),
                    height: screenWidth(8),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.mainPurpleColor,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10))),
                      onPressed: () {
                        //  controller.makeRequest();
                        controller.runLoadingFutureFunction(
                            function: controller.makeRequest());
                      },
                      child: Text(
                        "اطلب الخدمة",
                        style: TextStyle(
                            fontSize: screenWidth(20), color: Colors.white),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
                ElevatedButton(
                    onPressed: () {
                      controller.checkStatus();
                    },
                    child: Text("عرض حالة الطلب")),
                ElevatedButton(
                    onPressed: () {
                      controller.cahngeDate();
                    },
                    child: Text("تغيير موعد الطلب")),
                     
                    
              ],
            ),
          ),
        ),
      ),
    );
  }
}
