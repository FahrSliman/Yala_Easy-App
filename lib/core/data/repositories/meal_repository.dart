// import 'package:dartz/dartz.dart';

// import '../../enum/request_type.dart';
// import '../../utilis/network_util.dart';
// import '../models/apis/meal_model.dart';
// import '../models/common_respons.dart';
// import '../network/endpoints/meal_endpoints.dart';
// import '../network/network_config.dart';


// class MealRepository {
//   Future<Either<String, List<MealModel>>> getAll() async {
//     try {
//       return NetworkUtil.sendRequest(
//         type: RequestType.GET,
//         url: MealEndPoints.getall,
//         headers: NetworkConfig.getHeaders(needAuth: false),
//       ).then((response) {
//         CommonResponse<List<dynamic>> commonResponse =
//             CommonResponse.fromJson(response);

//         if (commonResponse.getStatus) {
//           List<MealModel> result = [];
//           commonResponse.data!.forEach(
//             (element) {
//               result.add(MealModel.fromJson(element));
//             },
//           );
//           return Right(result);
//         } else {
//           return Left(commonResponse.message ?? '');
//         }
//       });
//     } catch (e) {
//       return Left(e.toString());
//     }
//   }
// }
