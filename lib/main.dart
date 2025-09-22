import 'package:YalaEasy/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app/my_app.dart';
import 'app/myapp_controller.dart';
import 'core/data/repositories/shared_preferences_repositories.dart';
import 'core/services/cart_services.dart';
import 'core/services/connectivity_service.dart';

Future<void> main() async {
  // final credentials = auth.clientViaApplicationDefaultCredentials(scopes: [""]);
  // print(credentials);
  WidgetsFlutterBinding.ensureInitialized();
   await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await Get.putAsync(
    () async {
      var sharedPref = await SharedPreferences.getInstance();
      return sharedPref;
    },
  );

  Get.put(SharedPreferencesRepositories());
  Get.put(CartService());
  // Get.put(LocationService());
  Get.put(ConnectivityService());
  Get.put(MyAppController());

 

  // Get.put(NotificationService());

  runApp(MyApp());
}
