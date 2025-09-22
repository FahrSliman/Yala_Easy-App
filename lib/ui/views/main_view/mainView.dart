import 'package:YalaEasy/core/enum/bottom_navigation.dart';
import 'package:YalaEasy/ui/views/main_view/home_view/home_view.dart';
import 'package:YalaEasy/ui/views/main_view/option_view/optionView.dart';
import 'package:YalaEasy/ui/views/main_view/settingView/setting_view.dart';
import 'package:YalaEasy/ui/views/main_view/widgets/navBar.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
class MainView extends StatefulWidget {
  const MainView({super.key});

  @override
  State<MainView> createState() => _MainViewState();
}

class _MainViewState extends State<MainView> {

  GlobalKey<ScaffoldState> key = GlobalKey<ScaffoldState>();

  TextEditingController searchController = TextEditingController();

  BottomNavigationEnum select = BottomNavigationEnum.HOME;
  PageController controller = PageController(initialPage: 1);

  @override
  Widget build(BuildContext context) {


    return SafeArea(
      bottom: true,
      child: Scaffold(
         
        key: key,
        resizeToAvoidBottomInset: false,
        body: Stack(
          
          children: [
            PageView(
              physics: NeverScrollableScrollPhysics(),
              controller: controller,
              children: [
              OptioView(),
              HomeView(),
              SettingView()
              ],
            ),
            
            
            BottomNavigationWidget(
              bottomNavigation: select,
              onTap: (selected , pageNumber ) {
                // key.currentState!.openDrawer();
                setState(() {
                  select = selected;
                }
                );
                controller.jumpToPage(pageNumber);
              },
            ),
          ],
        ),
      ),
    );
  }
}