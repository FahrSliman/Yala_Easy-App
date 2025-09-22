import 'dart:convert';
import 'package:get/get.dart';
import 'package:get/get_rx/get_rx.dart';
import 'package:http/http.dart' as http;
import '../../../../core/data/models/apis/category_model.dart';
import '../../../../core/enum/operation_type.dart';
import '../../../../core/enum/request_status.dart';
import '../../../../core/services/base_controller.dart';
import '../../../shared/utils.dart';

class HomePageController extends BaseController {
  RxList categories = <CategoryModel>[].obs;
  RxString points = "".obs;

  bool get isCategoryLoading =>
      requestStatus.value == RequestStatus.LOADING &&
      operationType.contains(OperationType.CATEGORY);

  @override
  void onInit() {
    fetchData();
    fetchUserPoints();
    super.onInit();
  }

  void fetchData() async {
    String apiUrl = 'http://192.168.43.50:6000/api/get_all_categories';

    var headers = {
      'token': 'Bearer ${storage.getToken()}',
      'Content-Type': 'application/json',
    };
    var response = await http.get(Uri.parse(apiUrl), headers: headers);

    if (response.statusCode == 200) {
      var jsonData = jsonDecode(response.body);
      categories.value = (jsonData['categories'] as List)
          .map((categoryJson) => CategoryModel.fromJson(categoryJson))
          .toList();
    } else {}
  }

  Future<void> fetchUserPoints() async {
    try {
      final response = await http.post(
        Uri.parse('http://192.168.43.50:6000/api/get_client_points'),
        headers: <String, String>{
          'Content-Type': 'application/json',
          'token': 'Bearer ${storage.getToken()}',
        },
        body: jsonEncode(<String, dynamic>{'client_id': storage.getUserId()}),
      );

      if (response.statusCode == 200) {
        Map<String, dynamic> data = jsonDecode(response.body);
        if (data['status'] == true) {
          points.value = data['points'].toString();
          print(points);
        }
      } else {
        print('Failed to fetch points');
      }
    } catch (e) {
      print('Error: $e');
    }
  }
}
