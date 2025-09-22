import 'package:YalaEasy/ui/views/LoginView/LoginView.dart';
import 'package:YalaEasy/ui/views/firebase/one.dart';
import 'package:YalaEasy/ui/views/main_view/home_view/home_view.dart';
import 'package:YalaEasy/ui/views/mapView/map_view.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import '../core/enum/connectivity_status.dart';
import '../core/translation/app_translation.dart';
import '../ui/shared/utils.dart';

class MyApp extends StatefulWidget {

 const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    FirebaseAuth.instance
  .authStateChanges()
  .listen((User? user) {
    if (user == null) {
      print('User is currently signed out!');
    } else {
      print('User is signed in!');
    }
  });
    super.initState();
    
  }
  @override
  Widget build(BuildContext context) {
    return StreamProvider(
        create: (context) =>
            connectivityService.connectivityStatusController.stream,
        initialData: ConnectivityStatus.ONLINE,
        child: GetMaterialApp(
            defaultTransition: GetPlatform.isAndroid
            ? Transition.fadeIn
            : Transition.cupertino,
           
            translations: AppTranslation(),
            locale: getLocal(),
            fallbackLocale: getLocal(),
            builder: BotToastInit(),
            navigatorObservers: [BotToastNavigatorObserver()], 
            debugShowCheckedModeBanner: false,
            textDirection: TextDirection.rtl,
            home: HomeView()));
  }
}

Locale getLocal() {
  if (storage.getAppLanguage() == 'en') {
    return Locale('en', 'US');
  } else {
    return Locale('ar', 'SA');
  }
}
