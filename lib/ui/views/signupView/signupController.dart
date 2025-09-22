import 'dart:convert';
import 'package:YalaEasy/core/services/base_controller.dart';
import 'package:YalaEasy/ui/shared/utils.dart';
import 'package:YalaEasy/ui/views/verifyPass/verifyPassView.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
class SignupController extends BaseController {
  TextEditingController fname = TextEditingController();
  TextEditingController lname = TextEditingController();
  TextEditingController password = TextEditingController();
  TextEditingController password_confirmation = TextEditingController();
  TextEditingController email = TextEditingController();
  final GlobalKey<FormState> sKey = GlobalKey<FormState>();
  void backFunk() {
    Get.back();
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "تحقق من كلمة السر";
    }
    return null;
  }

  String? validateVerifyPassword(String? value) {
    if (value == null || value.isEmpty) {
      return "تحقق من كلمة السر";
    } else if (value != password.text) {
      return "كلمة السر غير متطابقة";
    }
    return null;
  }

  void navigateFunc() {
    Get.to(VerifyPassView());
  }



Future<void> registerAccount() async {
  if (sKey.currentState!.validate()) {
     final String url = 'http://192.168.43.50:6000/api/auth/register';
  Map<String, dynamic> userData = {
    "fname":fname.text ,
    "lname":lname.text ,
    "password":password.text,
    "password_confirmation" : password_confirmation.text,
    "email": email.text,
    
  };

  final response = await http.post(Uri.parse(url),
      headers: <String, String>{
        'Content-Type': 'application/json; charset=UTF-8',
      },
      body: jsonEncode(userData)
  );

  if (response.statusCode == 200) {
 
    Map<String, dynamic> responseBody = json.decode(response.body);
    if (responseBody['status'] == true) {
     
      Map<String, dynamic> clientData = responseBody['client'];
      
     
      String id = clientData['id'].toString();
      String token = clientData['token'];
     storage.setToken(token);
      setIdUser(id);
     
      print(storage.getToken());
    } else {
      
      String errorMessage = responseBody['msg'];
      print('خطأ: $errorMessage');
    }
  } else {
    
    print('حدث خطأ: ${response.statusCode}');
  }
}
  }
}
