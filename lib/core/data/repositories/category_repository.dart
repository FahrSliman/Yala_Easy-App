// // import 'package:dartz/dartz.dart';
// // import '../../enum/request_type.dart';
// // import '../../utilis/network_util.dart';
// // import '../models/apis/category_model.dart';
// // import '../models/common_respons.dart';
// // import '../network/endpoints/category_endpoints.dart';
// // import '../network/network_config.dart';

// // class CategoryRepository {
// //   Future<Either<String, List<CategoryModel>>> getAll() async {
// //     try {
// //       return NetworkUtil.sendRequest(
// //         type: RequestType.GET,
// //         url: CategoryEndpoints.getall,
       
// //         headers: NetworkConfig.getHeaders(needAuth: false),
// //       ).then((response) {
// //         CommonResponse<List<dynamic>> commonResponse =
// //             CommonResponse.fromJson(response);

// //         if (commonResponse.getStatus) {
// //           List<CategoryModel> result = [];
// //           commonResponse.data!.forEach((element)
// //           {
// //             result.add(CategoryModel.fromJson(element));
// //           }
// //           );
// //           return Right(result);
// //         } else {
// //           return Left(commonResponse.message ?? '');
// //         }
// //       });
// //     } catch (e) {
// //       return Left(e.toString());
// //     }
// //   }

  
// // }
// import 'package:YalaEasy/core/data/models/apis/category_model.dart';
// import 'package:YalaEasy/core/data/models/common_respons.dart';
// import 'package:YalaEasy/core/data/network/endpoints/category_endpoints.dart';
// import 'package:YalaEasy/core/data/network/network_config.dart';
// import 'package:YalaEasy/core/enum/request_type.dart';
// import 'package:YalaEasy/core/utilis/network_util.dart';
// import 'package:dartz/dartz.dart';

// class CategoryRepository {
//   Future<Either<String, List<CategoryModel>>> getAllProducts() async {
//     try {
//       return NetworkUtil.sendRequest(
//         type: RequestType.GET,
//         url: ProductEndPoints.getProducts,
       
//         headers: NetworkConfig.getHeaders(needAuth: true,),
//       ).then((response) {
//         CommonResponse<List<dynamic>> commonResponse =
//             CommonResponse.fromJson(response);

//         if (commonResponse.getStatusCode) {
//           List<CategoryModel> result = [];
//           commonResponse.data!.forEach((element)
//           {
//             result.add(CategoryModel.fromJson(element));
//           }
//           );
//           return Right(result.cast<CategoryModel>());
//         } else {
//           return Left(commonResponse.message ?? '');
//         }
//       });
//     } catch (e) {
//       return Left(e.toString());
//     }
//   }

  
// }