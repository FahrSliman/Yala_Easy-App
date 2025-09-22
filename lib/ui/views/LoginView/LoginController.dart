import 'dart:convert';
import 'package:YalaEasy/core/services/base_controller.dart';
import 'package:YalaEasy/ui/shared/utils.dart';
import 'package:YalaEasy/ui/views/main_view/mainView.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class LoginController extends BaseController {
  TextEditingController emailController = TextEditingController(text: "any@email.com");
  TextEditingController passwordController = TextEditingController(text: "password");

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

Future<void> loginUser() async {
 if(formKey.currentState!.validate()){
   final response = await http.post(
    Uri.parse('http://192.168.43.50:6000/api/auth/login'),
    headers: <String, String>{
      'Content-Type': 'application/json; charset=UTF-8',
    },
    body: jsonEncode(<String, String>{
      'email': emailController.text,
      'password': passwordController.text,
    }),
  );

  if (response.statusCode == 200) {
    Map<String, dynamic> data = jsonDecode(response.body);
    if (data['status'] == true) {
      var token = data['client']['token'];
      var client_id = data['client']['id'];
      print(data['msg']);
      Get.to(MainView());
      storage.setToken(token);
      storage.setUserId(client_id);
      storage.setIsLoggedIn(true);
      print(storage.getUserId());
    } else {
      print(data['msg']);
      BotToast.showText(text: data['msg']);
    }
  } else {
    BotToast.showText(text: 'حاول مرة أخرى');
    print('حاول مرة أخرى');
  }
 }
}
}
