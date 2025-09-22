import 'dart:convert';

import 'package:YalaEasy/core/services/base_controller.dart';
import 'package:YalaEasy/ui/shared/utils.dart';
import 'package:YalaEasy/ui/views/main_view/mainView.dart';
import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;


class MakeRequestController extends BaseController {
  TextEditingController fname = TextEditingController();
  TextEditingController lname = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController location = TextEditingController();
  final GlobalKey<FormState> _key = GlobalKey();
Future<void> makeRequest() async {
  if (_key.currentState!.validate()) {
    final response = await http.post(
    Uri.parse('http://192.168.43.50:6000/api/make_new_request'),
    headers: <String, String>{
      'Content-Type': 'application/json; charset=UTF-8',
      'token': 'Bearer ${storage.getToken()}'
    },
    body: jsonEncode(<String, dynamic>{
      'client_id':storage.getUserId(),
      'client_name': fname.text + lname.text,
      'location': location.text,
      'phone': phone.text,
      'request_type_value' : storage.getType(),
      'device_id' : storage.getDeviceId(),
    }),
  );

  if (response.statusCode == 200) {
    Map<String, dynamic> data = jsonDecode(response.body);
    if (data['status'] == true) {
    //  Get.to(MainView());
     BotToast.showText(text: data['msg']);
     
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

Future<void> checkStatus() async {
  final response = await http.post(
    Uri.parse('http://192.168.43.50:6000/api/show_request_status'),
    headers: <String, String>{
      'Content-Type': 'application/json; charset=UTF-8',
      'token': 'Bearer ${storage.getToken()}'
    },
    body: jsonEncode(<String, dynamic>{
      'client_id':storage.getUserId(),
    }),
  );

  if (response.statusCode == 200) {
    Map<String, dynamic> data = jsonDecode(response.body);
    if (data['status'] == true) {
    //  Get.to(MainView());
     BotToast.showText(text: data['msg']);
     
    } else {
      print(data['msg']);
      BotToast.showText(text: data['msg']);
    }
  } else {
    BotToast.showText(text: 'حاول مرة أخرى');
    print('حاول مرة أخرى');
  }
}
Future<void> cahngeDate() async {
  final response = await http.post(
    Uri.parse('http://192.168.43.50:6000/api/choose_another_date'),
    headers: <String, String>{
      'Content-Type': 'application/json; charset=UTF-8',
      'token': 'Bearer ${storage.getToken()}'
    },
    body: jsonEncode(<String, dynamic>{
      'client_id':storage.getUserId(),
    }),
  );

  if (response.statusCode == 200) {
    Map<String, dynamic> data = jsonDecode(response.body);
    if (data['status'] == true) {
    //  Get.to(MainView());
     BotToast.showText(text: data['msg']);
     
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