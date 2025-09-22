// import 'dart:convert';

// import 'package:YalaEasy/core/services/base_controller.dart';
// import 'package:YalaEasy/ui/shared/utils.dart';
// import 'package:get/get.dart';
// import 'package:http/http.dart' as http;

// class ChooseServiceControlerr extends BaseController {
//    RxList<String> nameList = <String>[].obs;
//   @override
//   void onInit() {
//     fetchDevicesByCategory();
//     super.onInit();
//   }
  
//  Future <void> fetchDevicesByCategory() async {
//   final String baseUrl = 'http://192.168.78.61:6000/api';
//   try {
//     final response = await http.post(
//       Uri.parse('$baseUrl/get_devices_by_category'),
//       headers: <String, String>{
//         'Content-Type': 'application/json', // نقل تعيين الـ Content-Type لأول المصفوفة
//         'token': 'Bearer ${storage.getToken()}',
//       },
//       body: jsonEncode(<String, dynamic>{'category_id': storage.getCategoryId()}), // استخدام jsonEncode لتحويل البيانات إلى JSON
//     );

//     if (response.statusCode == 200) {
//       Map<String, dynamic> data = jsonDecode(response.body);
//       if (data['status'] == true) {
//         List<dynamic> devicesData = data['devices'];
//         List<String> deviceNames = devicesData
//             .map((device) => device['name'].toString()) // تأكد من تحويل قيمة 'name' إلى String
//             .toList();
//         nameList.addAll(deviceNames);
//         print(nameList);
//       }
//     } else {
//       throw Exception('Failed to fetch devices');
//     }
//   } catch (e) {
//     print('Error: $e');
//   }
// }
// }
