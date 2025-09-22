import 'dart:convert';
import 'package:YalaEasy/core/services/base_controller.dart';
import 'package:YalaEasy/ui/shared/utils.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class SetUpController extends BaseController {
  RxList<String> nameList = <String>[].obs;
  RxList<String> imageList = <String>[].obs;
  RxList<String> priceList = <String>[].obs;
  RxList<int> idList = <int>[].obs;
  RxList<String> descriptionList= <String>[].obs;
  RxList<String> detailsList= <String>[].obs;
  List<List<String>> imageFilenamesList = <List<String>>[].obs;
  final String baseUrl =
      'http://192.168.43.50:6000'; // Base URL of your API server

  @override
  void onInit() {
    fetchDevicesByCategory();
    super.onInit();
  }

  Future<void> fetchDevicesByCategory() async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/api/get_devices_by_category'),
        headers: <String, String>{
          'Content-Type': 'application/json',
          'token': 'Bearer ${storage.getToken()}',
        },
        body: jsonEncode(
            <String, dynamic>{'category_id': storage.getCategoryId()}),
      );

      if (response.statusCode == 200) {
        Map<String, dynamic> data = jsonDecode(response.body);
        if (data['status'] == true) {
          List<dynamic> devicesData = data['devices'];

          List<String> deviceNames =
              devicesData.map((device) => device['name'].toString()).toList();
          nameList.addAll(deviceNames);

          List<int> devicesId =
              devicesData.map((device) => device['id'] as int).toList();
          idList.addAll(devicesId);

          List<String> deviceImagePaths = devicesData
              .map((device) => device['image_path'].toString())
              .toList();
          List<String> deviceImageUrls =
              deviceImagePaths.map((path) => '$path').toList();
          imageList.addAll(deviceImageUrls);

          List<String> priceofDevice =
              devicesData.map((device) => device['price'].toString()).toList();
              priceList.addAll(priceofDevice);

          List<String> descriptionOfDevicce =
              devicesData.map((device) => device['description'].toString()).toList();
              descriptionList.addAll(descriptionOfDevicce);
          
          List<String> detailsOfDvice =
              devicesData.map((device) => device['details'].toString()).toList();
              detailsList.addAll(detailsOfDvice);
          print(descriptionList);
          print(detailsList);
          print(nameList);
          print(imageList);
          print(priceList);
          print(idList);
        }
      } else {
        throw Exception('Failed to fetch devices');
      }
    } catch (e) {
      print('Error: $e');
    }
  }
}
