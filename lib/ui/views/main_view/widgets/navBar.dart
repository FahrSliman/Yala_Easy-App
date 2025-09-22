import 'package:YalaEasy/core/enum/bottom_navigation.dart';
import 'package:YalaEasy/ui/shared/colors.dart';
import 'package:YalaEasy/ui/shared/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class BottomNavigationWidget extends StatefulWidget {
  final BottomNavigationEnum bottomNavigation;
  final Function(BottomNavigationEnum, int) onTap;
  BottomNavigationWidget(
      {Key? key, required this.bottomNavigation, required this.onTap})
      : super(key: key);

  @override
  State<BottomNavigationWidget> createState() =>
      _BottomNavigationWidgetState();
}

class _BottomNavigationWidgetState extends State<BottomNavigationWidget> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Align(
      alignment: Alignment.bottomCenter,
      child: Padding(
        padding:  EdgeInsets.symmetric(vertical: screenWidth(20)),
        child: Container(
          width: screenWidth(1.1),
          height: screenWidth(5),
           decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8), color: Colors.white,  boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.3),
            spreadRadius: 2,
            blurRadius: 5,
          ),
        ],),
                padding: EdgeInsets.only(top: screenWidth(25)),
              
            
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              navItem(
                size: size,
                imageName: 'ic_option',
                text: 'القائمة',
                isSelected: widget.bottomNavigation == BottomNavigationEnum.OPTIONS,
                onTap: () {
                  widget.onTap(BottomNavigationEnum.OPTIONS, 0);
                },
              ),
              navItem(
                size: size,
                imageName: 'ic_home',
                text: 'الرئيسية',
                isSelected: widget.bottomNavigation == BottomNavigationEnum.HOME,
                onTap: () {
                  widget.onTap(BottomNavigationEnum.HOME, 1);
                  setState(() {
                   
                  });
                },
              ),
              navItem(
                size: size,
                imageName: 'ic_setting',
                text: 'الإعدادات',
                isSelected: widget.bottomNavigation == BottomNavigationEnum.SETTING,
                onTap: () {
                  widget.onTap(BottomNavigationEnum.SETTING, 2);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget navItem({
    required Size size,
    required String imageName,
    required String text,
    required bool isSelected,
    required Function onTap,
  }) {
    return InkWell(
      onTap: () {
        onTap();
      },
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: size.width * 0.03),
        child: Column(
          children: [
            SvgPicture.asset(
              'images/$imageName.svg',
              width: isSelected ? screenWidth(14) :screenWidth(17),
              // ignore: deprecated_member_use
              color: isSelected ? AppColors.mainPurpleColor : AppColors.mainGreyColor,
            ),
            SizedBox(height: size.width * 0.01),
            Text(text),
          ],
        ),
      ),
    );
  }
}